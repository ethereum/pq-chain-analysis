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
    bytes store_b; // storage slot: 0x02
    bytes store_m; // storage slot: 0x03
    address store_d; // storage slot: 0x05
    address store_e; // storage slot: 0x05
    bytes store_f; // storage slot: 0x06
    bytes store_h; // storage slot: 0x07
    bytes store_i; // storage slot: 0x08
    uint8 store_g; // storage slot: 0x09
    uint8 store_n; // storage slot: 0x09
    bytes store_k; // storage slot: 0x0a
    bytes store_l; // storage slot: 0x0b
    uint8 store_j; // storage slot: 0x0c
    uint8 store_o; // storage slot: 0x0c
    
    mapping(address => bytes) storage_map_c; // storage slot: 0x00
    mapping(address => mapping(address => bytes)) storage_map_a; // storage slot: 0x01
    
    event Event_2a829c0f();
    event Event_8be0079c();
    event Event_8c5be1e5();
    event Transfer(address, address, uint256);
    
    /// @custom:selector    0x06fdde03
    /// @custom:signature   Unresolved_06fdde03(address arg0, address arg1, uint256 arg2) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_06fdde03(address arg0, address arg1, uint256 arg2) public payable returns (bool) {
        if (0x06fdde03 == msg.data[0] >> 0xe0) {
            require(msg.value);
        } else {
            if (0x095ea7b3 == msg.data[0] >> 0xe0) {
                require(!(arg0 - arg0));
                require(!(arg1 - arg1));
                require(msg.sender != 0, "ERC20: approve from the zero address");
                require(arg0 != 0, "ERC20: approve to the zero address");
                storage_map_a[msg.sender][arg0] = arg1 | 0 & storage_map_a[msg.sender][arg0];
                emit Event_8c5be1e5(msg.sender, arg0, arg1);
                return true;
            } else {
                if (0x18160ddd == msg.data[0] >> 0xe0) {
                    return store_b;
                } else {
                    if (0x23b872dd == msg.data[0] >> 0xe0) {
                        require(!(arg0 - arg0));
                        require(!(arg1 - arg1));
                        require(!(arg2 - arg2));
                        if (storage_map_a[arg0][msg.sender] - type(uint256).max) {
                            require(storage_map_a[arg0][msg.sender] >= arg2, "ERC20: insufficient allowance");
                            if (arg0 == 0) {
                                revert("ERC20: approve from the zero address");
                            } else {
                                revert("ERC20: approve to the zero address");
                            }
                        } else {
                            require(storage_map_c[arg0] >= arg2, "ERC20: transfer amount exceeds balance");
                            storage_map_c[arg0] = storage_map_c[arg0] - arg2 | 0 & storage_map_c[arg0];
                            storage_map_c[arg1] = storage_map_c[arg1] + arg2 | 0 & storage_map_c[arg1];
                            emit Transfer(arg0, arg1, arg2);
                            return true;
                        }
                    } else {
                        if (0x313ce567 == msg.data[0] >> 0xe0) {
                            return 0x12;
                        } else {
                            if (0x39509351 == msg.data[0] >> 0xe0) {
                                require(msg.data.length - 0x04 < 0x40);
                            } else {
                                if (0x70a08231 == msg.data[0] >> 0xe0) {
                                    require(msg.data.length - 0x04 < 0x20);
                                } else {
                                    if (0x715018a6 == msg.data[0] >> 0xe0) {
                                        require(store_d == msg.sender, "Ownable: caller is not the owner");
                                        store_e = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_e;
                                        emit Event_8be0079c(store_d, 0);
                                        return ;
                                    } else {
                                        if (0x7556a6ea == msg.data[0] >> 0xe0) {
                                            require(memory[0x20]);
                                            address var_g = ecrecover(store_f, store_j, store_k, store_l);
                                            require(memory[0x20]);
                                            require(var_g == msg.sender, "");
                                            if (0 == (address(this).balance == 0)) {
                                                payable(address(msg.sender)).transfer(address(this).balance);
                                            } else {
                                                payable(address(msg.sender)).transfer(address(this).balance);
                                                if (0 == ret0.length) {
                                                    require(success, "");
                                                    return ;
                                                }
                                            }
                                        } else {
                                            if (0x8da5cb5b == msg.data[0] >> 0xe0) {
                                                require(msg.value);
                                            } else {
                                                if (0x95d89b41 == msg.data[0] >> 0xe0) {
                                                    require(msg.value);
                                                } else {
                                                    if (0xa457c2d7 == msg.data[0] >> 0xe0) {
                                                        require(msg.data.length - 0x04 < 0x40);
                                                    } else {
                                                        if (0xa9059cbb == msg.data[0] >> 0xe0) {
                                                            require(msg.data.length - 0x04 < 0x40);
                                                        } else {
                                                            if (0xd11633dc == msg.data[0] >> 0xe0) {
                                                                require(arg0 <= 0xffffffffffffffff);
                                                            } else {
                                                                if (0xdd62ed3e == msg.data[0] >> 0xe0) {
                                                                    require(msg.data.length - 0x04 < 0x40);
                                                                } else {
                                                                    if (!(0xf2fde38b - (msg.data[0] >> 0xe0))) {
                                                                        require(msg.value);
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
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   Unresolved_095ea7b3(address arg0, address arg1, uint256 arg2, uint256 arg3) public payable returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_095ea7b3(address arg0, address arg1, uint256 arg2, uint256 arg3) public payable returns (bytes memory) {
        if (0x06fdde03 == msg.data[0] >> 0xe0) {
            if (store_m / 0x02 < 0x20 != (store_m & 0x01)) {
                if (0x01 == (store_m & 0x01)) {
                    if (!(var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                        uint256 var_d = var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        return abi.encodePacked(var_d + 0x20 - var_d, var_g);
                    }
                } else {
                    if (!(var_d + (0 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (0 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                        uint256 var_d = var_d + (0 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        uint256 var_a = var_d + 0x20 - var_d;
                        return abi.encodePacked(var_a, var_g);
                    }
                }
            }
        } else {
            if (0x095ea7b3 == msg.data[0] >> 0xe0) {
                require(msg.data.length - 0x04 < 0x40);
            } else {
                if (0x18160ddd == msg.data[0] >> 0xe0) {
                    return store_b;
                } else {
                    if (0x23b872dd == msg.data[0] >> 0xe0) {
                        require(!(arg0 - arg0));
                        require(!(arg1 - arg1));
                        require(!(arg2 - arg2));
                        if (storage_map_a[arg0][msg.sender] - type(uint256).max) {
                            require(storage_map_a[arg0][msg.sender] >= arg2, "ERC20: insufficient allowance");
                            if (arg0 == 0) {
                                revert("ERC20: approve from the zero address");
                            } else {
                                revert("ERC20: approve to the zero address");
                            }
                        } else {
                            require(storage_map_c[arg0] >= arg2, "ERC20: transfer amount exceeds balance");
                            storage_map_c[arg0] = storage_map_c[arg0] - arg2 | 0 & storage_map_c[arg0];
                            storage_map_c[arg1] = storage_map_c[arg1] + arg2 | 0 & storage_map_c[arg1];
                            emit Transfer(arg0, arg1, arg2);
                            return 0x01;
                        }
                    } else {
                        if (0x313ce567 == msg.data[0] >> 0xe0) {
                            return 0x12;
                        } else {
                            if (0x39509351 == msg.data[0] >> 0xe0) {
                                require(msg.data.length - 0x04 < 0x40);
                            } else {
                                if (0x70a08231 == msg.data[0] >> 0xe0) {
                                    require(msg.data.length - 0x04 < 0x20);
                                } else {
                                    if (0x715018a6 == msg.data[0] >> 0xe0) {
                                        require(store_e == msg.sender, "Ownable: caller is not the owner");
                                        store_e = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_e;
                                        emit Event_8be0079c(store_e, 0);
                                        return ;
                                    } else {
                                        if (0x7556a6ea == msg.data[0] >> 0xe0) {
                                            require(msg.value);
                                        } else {
                                            if (0x8da5cb5b == msg.data[0] >> 0xe0) {
                                                require(msg.value);
                                            } else {
                                                if (0x95d89b41 == msg.data[0] >> 0xe0) {
                                                    require(msg.value);
                                                } else {
                                                    if (0xa457c2d7 == msg.data[0] >> 0xe0) {
                                                        require(msg.data.length - 0x04 < 0x40);
                                                    } else {
                                                        if (0xa9059cbb == msg.data[0] >> 0xe0) {
                                                            require(msg.data.length - 0x04 < 0x40);
                                                        } else {
                                                            if (0xd11633dc == msg.data[0] >> 0xe0) {
                                                                require(arg0 <= 0xffffffffffffffff);
                                                                if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !((msg.data[0x04 + arg0] * 0x20 + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | (msg.data[0x04 + arg0] * 0x20 + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0)) {
                                                                    uint256 var_d = var_d + (msg.data[0x04 + arg0] * 0x20 + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                                                    if (0x04 + arg0 + 0x20 < 0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] * 0x20) {
                                                                        require(msg.data[0x04 + arg0 + 0x20] <= 0xffffffffffffffff);
                                                                        if (!(var_d + 0x60 > 0xffffffffffffffff | var_d + 0x60 < var_d)) {
                                                                            uint256 var_d = var_d + 0x60;
                                                                            require(!(address(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]) - msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]));
                                                                            require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20] <= 0xffffffffffffffff);
                                                                            if (msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20]] <= 0xffffffffffffffff && !(var_d + ((msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20]] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + ((msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20]] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                                                                                uint256 var_d = var_d + ((msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20]] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                                                                require(msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] - msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]);
                                                                            }
                                                                        }
                                                                    } else {
                                                                        require(memory[0x20]);
                                                                        address var_a = ecrecover(store_f, store_o, store_k, store_l);
                                                                        require(memory[0x20]);
                                                                        require(address(var_a) == msg.sender, "");
                                                                        if (0 >= var_g) {
                                                                            return ;
                                                                        } else {
                                                                            if (0 < var_g && (0 < var_g && 0 < var_g)) {
                                                                                payable(address(address(var_r))).transfer(var_s);
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            } else {
                                                                if (0xdd62ed3e == msg.data[0] >> 0xe0) {
                                                                    require(msg.data.length - 0x04 < 0x40);
                                                                } else {
                                                                    if (!(0xf2fde38b - (msg.data[0] >> 0xe0))) {
                                                                        require(msg.value);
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
    }
    
    /// @custom:selector    0x18160ddd
    /// @custom:signature   Unresolved_18160ddd(address arg0, address arg1, uint256 arg2) public payable returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_18160ddd(address arg0, address arg1, uint256 arg2) public payable returns (bytes memory) {
        if (0x06fdde03 == msg.data[0] >> 0xe0) {
            if (store_m / 0x02 < 0x20 != (store_m & 0x01)) {
                if (0x01 == (store_m & 0x01)) {
                    if (!(var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                        uint256 var_d = var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        return abi.encodePacked(var_d + 0x20 - var_d, var_g);
                    }
                } else {
                    if (!(var_d + (0 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (0 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                        uint256 var_d = var_d + (0 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        uint256 var_a = var_d + 0x20 - var_d;
                        return abi.encodePacked(var_a, var_g);
                    }
                }
            }
        } else {
            if (0x095ea7b3 == msg.data[0] >> 0xe0) {
                require(!(arg0 - arg0));
                require(!(arg1 - arg1));
                require(msg.sender != 0, "ERC20: approve from the zero address");
                require(arg0 != 0, "ERC20: approve to the zero address");
                storage_map_a[msg.sender][arg0] = arg1 | 0 & storage_map_a[msg.sender][arg0];
                emit Event_8c5be1e5(msg.sender, arg0, arg1);
                return 0x01;
            } else {
                if (0x18160ddd == msg.data[0] >> 0xe0) {
                    require(msg.value);
                } else {
                    if (0x23b872dd == msg.data[0] >> 0xe0) {
                        require(!(arg0 - arg0));
                        require(!(arg1 - arg1));
                        require(!(arg2 - arg2));
                        if (storage_map_a[arg0][msg.sender] - type(uint256).max) {
                            require(storage_map_a[arg0][msg.sender] >= arg2, "ERC20: insufficient allowance");
                            if (arg0 == 0) {
                                revert("ERC20: approve from the zero address");
                            } else {
                                revert("ERC20: approve to the zero address");
                            }
                        } else {
                            require(storage_map_c[arg0] >= arg2, "ERC20: transfer amount exceeds balance");
                            storage_map_c[arg0] = storage_map_c[arg0] - arg2 | 0 & storage_map_c[arg0];
                            storage_map_c[arg1] = storage_map_c[arg1] + arg2 | 0 & storage_map_c[arg1];
                            emit Transfer(arg0, arg1, arg2);
                            return 0x01;
                        }
                    } else {
                        if (0x313ce567 == msg.data[0] >> 0xe0) {
                            return 0x12;
                        } else {
                            if (0x39509351 == msg.data[0] >> 0xe0) {
                                require(msg.data.length - 0x04 < 0x40);
                            } else {
                                if (0x70a08231 == msg.data[0] >> 0xe0) {
                                    require(msg.data.length - 0x04 < 0x20);
                                } else {
                                    if (0x715018a6 == msg.data[0] >> 0xe0) {
                                        require(store_e == msg.sender, "Ownable: caller is not the owner");
                                        store_e = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_e;
                                        emit Event_8be0079c(store_e, 0);
                                        return ;
                                    } else {
                                        if (0x7556a6ea == msg.data[0] >> 0xe0) {
                                            require(memory[0x20]);
                                            address var_a = ecrecover(store_f, store_o, store_k, store_l);
                                            require(memory[0x20]);
                                            require(address(var_a) == msg.sender, "");
                                            if (0 == (address(this).balance == 0)) {
                                                payable(address(msg.sender)).transfer(address(this).balance);
                                            } else {
                                                payable(address(msg.sender)).transfer(address(this).balance);
                                                if (0 == ret0.length) {
                                                    require(success, "");
                                                    return ;
                                                }
                                            }
                                        } else {
                                            if (0x8da5cb5b == msg.data[0] >> 0xe0) {
                                                require(msg.value);
                                            } else {
                                                if (0x95d89b41 == msg.data[0] >> 0xe0) {
                                                    require(msg.value);
                                                } else {
                                                    if (0xa457c2d7 == msg.data[0] >> 0xe0) {
                                                        require(msg.data.length - 0x04 < 0x40);
                                                    } else {
                                                        if (0xa9059cbb == msg.data[0] >> 0xe0) {
                                                            require(msg.data.length - 0x04 < 0x40);
                                                        } else {
                                                            if (0xd11633dc == msg.data[0] >> 0xe0) {
                                                                require(arg0 <= 0xffffffffffffffff);
                                                            } else {
                                                                if (0xdd62ed3e == msg.data[0] >> 0xe0) {
                                                                    require(msg.data.length - 0x04 < 0x40);
                                                                } else {
                                                                    if (!(0xf2fde38b - (msg.data[0] >> 0xe0))) {
                                                                        require(msg.value);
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
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_23b872dd(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (bytes memory) {
        if (0x06fdde03 == msg.data[0] >> 0xe0) {
            if (store_m / 0x02 < 0x20 != (store_m & 0x01)) {
                if (0x01 == (store_m & 0x01)) {
                    if (!(var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                        uint256 var_d = var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        return abi.encodePacked(var_d + 0x20 - var_d, var_g);
                    }
                } else {
                    if (!(var_d + (0 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (0 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                        uint256 var_d = var_d + (0 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        uint256 var_a = var_d + 0x20 - var_d;
                        return abi.encodePacked(var_a, var_g);
                    }
                }
            }
        } else {
            if (0x095ea7b3 == msg.data[0] >> 0xe0) {
                require(!(arg0 - arg0));
                require(!(arg1 - arg1));
                require(msg.sender != 0, "ERC20: approve from the zero address");
                require(arg0 != 0, "ERC20: approve to the zero address");
                storage_map_a[msg.sender][arg0] = arg1 | 0 & storage_map_a[msg.sender][arg0];
                emit Event_8c5be1e5(msg.sender, arg0, arg1);
                return 0x01;
            } else {
                if (0x18160ddd == msg.data[0] >> 0xe0) {
                    return store_b;
                } else {
                    if (0x23b872dd == msg.data[0] >> 0xe0) {
                        require(msg.data.length - 0x04 < 0x60);
                    } else {
                        if (0x313ce567 == msg.data[0] >> 0xe0) {
                            return 0x12;
                        } else {
                            if (0x39509351 == msg.data[0] >> 0xe0) {
                                require(!(arg0 - arg0));
                                require(!(arg1 - arg1));
                                if (storage_map_a[msg.sender][arg0] <= storage_map_a[msg.sender][arg0] + arg1) {
                                    require(msg.sender != 0, "ERC20: approve from the zero address");
                                    require(arg0 != 0, "ERC20: approve to the zero address");
                                    storage_map_a[msg.sender][arg0] = storage_map_a[msg.sender][arg0] + arg1 | 0 & storage_map_a[msg.sender][arg0];
                                    emit Event_8c5be1e5(msg.sender, arg0, storage_map_a[msg.sender][arg0] + arg1);
                                    return 0x01;
                                }
                            } else {
                                if (0x70a08231 == msg.data[0] >> 0xe0) {
                                    require(msg.data.length - 0x04 < 0x20);
                                } else {
                                    if (0x715018a6 == msg.data[0] >> 0xe0) {
                                        require(store_e == msg.sender, "Ownable: caller is not the owner");
                                        store_e = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_e;
                                        emit Event_8be0079c(store_e, 0);
                                        return ;
                                    } else {
                                        if (0x7556a6ea == msg.data[0] >> 0xe0) {
                                            require(msg.value);
                                        } else {
                                            if (0x8da5cb5b == msg.data[0] >> 0xe0) {
                                                require(msg.value);
                                            } else {
                                                if (0x95d89b41 == msg.data[0] >> 0xe0) {
                                                    require(msg.value);
                                                } else {
                                                    if (0xa457c2d7 == msg.data[0] >> 0xe0) {
                                                        require(!(arg0 - arg0));
                                                        require(!(arg1 - arg1));
                                                        require(storage_map_a[msg.sender][arg0] >= arg1, "ERC20: decreased allowance below zero");
                                                        require(msg.sender != 0, "ERC20: approve from the zero address");
                                                        require(arg0 != 0, "ERC20: approve to the zero address");
                                                        storage_map_a[msg.sender][arg0] = storage_map_a[msg.sender][arg0] - arg1 | 0 & storage_map_a[msg.sender][arg0];
                                                        emit Event_8c5be1e5(msg.sender, arg0, storage_map_a[msg.sender][arg0] - arg1);
                                                        return 0x01;
                                                    } else {
                                                        if (0xa9059cbb == msg.data[0] >> 0xe0) {
                                                            require(!(arg0 - arg0));
                                                            require(!(arg1 - arg1));
                                                            require(storage_map_c[msg.sender] >= arg1, "ERC20: transfer amount exceeds balance");
                                                            storage_map_c[msg.sender] = storage_map_c[msg.sender] - arg1 | 0 & storage_map_c[msg.sender];
                                                            storage_map_c[arg0] = storage_map_c[arg0] + arg1 | 0 & storage_map_c[arg0];
                                                            emit Transfer(msg.sender, arg0, arg1);
                                                            return 0x01;
                                                        } else {
                                                            if (0xd11633dc == msg.data[0] >> 0xe0) {
                                                                require(arg0 <= 0xffffffffffffffff);
                                                                if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !((msg.data[0x04 + arg0] * 0x20 + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | (msg.data[0x04 + arg0] * 0x20 + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0)) {
                                                                    uint256 var_d = var_d + (msg.data[0x04 + arg0] * 0x20 + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                                                    if (0x04 + arg0 + 0x20 < 0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] * 0x20) {
                                                                        require(msg.data[0x04 + arg0 + 0x20] <= 0xffffffffffffffff);
                                                                        if (!(var_d + 0x60 > 0xffffffffffffffff | var_d + 0x60 < var_d)) {
                                                                            uint256 var_d = var_d + 0x60;
                                                                            require(!(address(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]) - msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]));
                                                                            require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20] <= 0xffffffffffffffff);
                                                                            if (msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20]] <= 0xffffffffffffffff && !(var_d + ((msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20]] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + ((msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20]] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                                                                                uint256 var_d = var_d + ((msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20]] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                                                                require(msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] - msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]);
                                                                            }
                                                                        }
                                                                    } else {
                                                                        require(memory[0x20]);
                                                                        address var_a = ecrecover(store_f, store_o, store_k, store_l);
                                                                        require(memory[0x20]);
                                                                        require(address(var_a) == msg.sender, "");
                                                                        if (0 >= var_g) {
                                                                            return ;
                                                                        } else {
                                                                            if (0 < var_g && (0 < var_g && 0 < var_g)) {
                                                                                payable(address(address(var_r))).transfer(var_s);
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            } else {
                                                                if (0xdd62ed3e == msg.data[0] >> 0xe0) {
                                                                    require(msg.data.length - 0x04 < 0x40);
                                                                } else {
                                                                    if (!(0xf2fde38b - (msg.data[0] >> 0xe0))) {
                                                                        require(msg.value);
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
    }
    
    /// @custom:selector    0x313ce567
    /// @custom:signature   Unresolved_313ce567(address arg0, address arg1, uint256 arg2) public payable returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_313ce567(address arg0, address arg1, uint256 arg2) public payable returns (bytes memory) {
        if (0x06fdde03 == msg.data[0] >> 0xe0) {
            if (store_m / 0x02 < 0x20 != (store_m & 0x01)) {
                if (0x01 == (store_m & 0x01)) {
                    if (!(var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                        uint256 var_d = var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        return abi.encodePacked(var_d + 0x20 - var_d, var_g);
                    }
                } else {
                    if (!(var_d + (0 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (0 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                        uint256 var_d = var_d + (0 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        uint256 var_a = var_d + 0x20 - var_d;
                        return abi.encodePacked(var_a, var_g);
                    }
                }
            }
        } else {
            if (0x095ea7b3 == msg.data[0] >> 0xe0) {
                require(!(arg0 - arg0));
                require(!(arg1 - arg1));
                require(msg.sender != 0, "ERC20: approve from the zero address");
                require(arg0 != 0, "ERC20: approve to the zero address");
                storage_map_a[msg.sender][arg0] = arg1 | 0 & storage_map_a[msg.sender][arg0];
                emit Event_8c5be1e5(msg.sender, arg0, arg1);
                return 0x01;
            } else {
                if (0x18160ddd == msg.data[0] >> 0xe0) {
                    return store_b;
                } else {
                    if (0x23b872dd == msg.data[0] >> 0xe0) {
                        require(!(arg0 - arg0));
                        require(!(arg1 - arg1));
                        require(!(arg2 - arg2));
                        if (storage_map_a[arg0][msg.sender] - type(uint256).max) {
                            require(storage_map_a[arg0][msg.sender] >= arg2, "ERC20: insufficient allowance");
                            if (arg0 == 0) {
                                revert("ERC20: approve from the zero address");
                            } else {
                                revert("ERC20: approve to the zero address");
                            }
                        } else {
                            require(storage_map_c[arg0] >= arg2, "ERC20: transfer amount exceeds balance");
                            storage_map_c[arg0] = storage_map_c[arg0] - arg2 | 0 & storage_map_c[arg0];
                            storage_map_c[arg1] = storage_map_c[arg1] + arg2 | 0 & storage_map_c[arg1];
                            emit Transfer(arg0, arg1, arg2);
                            return 0x01;
                        }
                    } else {
                        if (0x313ce567 == msg.data[0] >> 0xe0) {
                            require(msg.value);
                        } else {
                            if (0x39509351 == msg.data[0] >> 0xe0) {
                                require(msg.data.length - 0x04 < 0x40);
                            } else {
                                if (0x70a08231 == msg.data[0] >> 0xe0) {
                                    require(msg.data.length - 0x04 < 0x20);
                                } else {
                                    if (0x715018a6 == msg.data[0] >> 0xe0) {
                                        require(store_e == msg.sender, "Ownable: caller is not the owner");
                                        store_e = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_e;
                                        emit Event_8be0079c(store_e, 0);
                                        return ;
                                    } else {
                                        if (0x7556a6ea == msg.data[0] >> 0xe0) {
                                            require(memory[0x20]);
                                            address var_a = ecrecover(store_f, store_o, store_k, store_l);
                                            require(memory[0x20]);
                                            require(address(var_a) == msg.sender, "");
                                            if (0 == (address(this).balance == 0)) {
                                                payable(address(msg.sender)).transfer(address(this).balance);
                                            } else {
                                                payable(address(msg.sender)).transfer(address(this).balance);
                                                if (0 == ret0.length) {
                                                    require(success, "");
                                                    return ;
                                                }
                                            }
                                        } else {
                                            if (0x8da5cb5b == msg.data[0] >> 0xe0) {
                                                require(msg.value);
                                            } else {
                                                if (0x95d89b41 == msg.data[0] >> 0xe0) {
                                                    require(msg.value);
                                                } else {
                                                    if (0xa457c2d7 == msg.data[0] >> 0xe0) {
                                                        require(msg.data.length - 0x04 < 0x40);
                                                    } else {
                                                        if (0xa9059cbb == msg.data[0] >> 0xe0) {
                                                            require(msg.data.length - 0x04 < 0x40);
                                                        } else {
                                                            if (0xd11633dc == msg.data[0] >> 0xe0) {
                                                                require(arg0 <= 0xffffffffffffffff);
                                                            } else {
                                                                if (0xdd62ed3e == msg.data[0] >> 0xe0) {
                                                                    require(msg.data.length - 0x04 < 0x40);
                                                                } else {
                                                                    if (!(0xf2fde38b - (msg.data[0] >> 0xe0))) {
                                                                        require(msg.value);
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
    }
    
    /// @custom:selector    0x39509351
    /// @custom:signature   Unresolved_39509351(address arg0, address arg1, uint256 arg2, uint256 arg3) public payable returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_39509351(address arg0, address arg1, uint256 arg2, uint256 arg3) public payable returns (bytes memory) {
        if (0x06fdde03 == msg.data[0] >> 0xe0) {
            if (store_m / 0x02 < 0x20 != (store_m & 0x01)) {
                if (0x01 == (store_m & 0x01)) {
                    if (!(var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                        uint256 var_d = var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        return abi.encodePacked(var_d + 0x20 - var_d, var_g);
                    }
                } else {
                    if (!(var_d + (0 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (0 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                        uint256 var_d = var_d + (0 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        uint256 var_a = var_d + 0x20 - var_d;
                        return abi.encodePacked(var_a, var_g);
                    }
                }
            }
        } else {
            if (0x095ea7b3 == msg.data[0] >> 0xe0) {
                require(!(arg0 - arg0));
                require(!(arg1 - arg1));
                require(msg.sender != 0, "ERC20: approve from the zero address");
                require(arg0 != 0, "ERC20: approve to the zero address");
                storage_map_a[msg.sender][arg0] = arg1 | 0 & storage_map_a[msg.sender][arg0];
                emit Event_8c5be1e5(msg.sender, arg0, arg1);
                return 0x01;
            } else {
                if (0x18160ddd == msg.data[0] >> 0xe0) {
                    return store_b;
                } else {
                    if (0x23b872dd == msg.data[0] >> 0xe0) {
                        require(!(arg0 - arg0));
                        require(!(arg1 - arg1));
                        require(!(arg2 - arg2));
                        if (storage_map_a[arg0][msg.sender] - type(uint256).max) {
                            require(storage_map_a[arg0][msg.sender] >= arg2, "ERC20: insufficient allowance");
                            if (arg0 == 0) {
                                revert("ERC20: approve from the zero address");
                            } else {
                                revert("ERC20: approve to the zero address");
                            }
                        } else {
                            require(storage_map_c[arg0] >= arg2, "ERC20: transfer amount exceeds balance");
                            storage_map_c[arg0] = storage_map_c[arg0] - arg2 | 0 & storage_map_c[arg0];
                            storage_map_c[arg1] = storage_map_c[arg1] + arg2 | 0 & storage_map_c[arg1];
                            emit Transfer(arg0, arg1, arg2);
                            return 0x01;
                        }
                    } else {
                        if (0x313ce567 == msg.data[0] >> 0xe0) {
                            return 0x12;
                        } else {
                            if (0x39509351 == msg.data[0] >> 0xe0) {
                                require(msg.data.length - 0x04 < 0x40);
                            } else {
                                if (0x70a08231 == msg.data[0] >> 0xe0) {
                                    require(msg.data.length - 0x04 < 0x20);
                                } else {
                                    if (0x715018a6 == msg.data[0] >> 0xe0) {
                                        require(store_e == msg.sender, "Ownable: caller is not the owner");
                                        store_e = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_e;
                                        emit Event_8be0079c(store_e, 0);
                                        return ;
                                    } else {
                                        if (0x7556a6ea == msg.data[0] >> 0xe0) {
                                            require(msg.value);
                                        } else {
                                            if (0x8da5cb5b == msg.data[0] >> 0xe0) {
                                                require(msg.value);
                                            } else {
                                                if (0x95d89b41 == msg.data[0] >> 0xe0) {
                                                    require(msg.value);
                                                } else {
                                                    if (0xa457c2d7 == msg.data[0] >> 0xe0) {
                                                        require(msg.data.length - 0x04 < 0x40);
                                                    } else {
                                                        if (0xa9059cbb == msg.data[0] >> 0xe0) {
                                                            require(msg.data.length - 0x04 < 0x40);
                                                        } else {
                                                            if (0xd11633dc == msg.data[0] >> 0xe0) {
                                                                require(arg0 <= 0xffffffffffffffff);
                                                                if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !((msg.data[0x04 + arg0] * 0x20 + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | (msg.data[0x04 + arg0] * 0x20 + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0)) {
                                                                    uint256 var_d = var_d + (msg.data[0x04 + arg0] * 0x20 + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                                                    if (0x04 + arg0 + 0x20 < 0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] * 0x20) {
                                                                        require(msg.data[0x04 + arg0 + 0x20] <= 0xffffffffffffffff);
                                                                        if (!(var_d + 0x60 > 0xffffffffffffffff | var_d + 0x60 < var_d)) {
                                                                            uint256 var_d = var_d + 0x60;
                                                                            require(!(address(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]) - msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]));
                                                                            require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20] <= 0xffffffffffffffff);
                                                                            if (msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20]] <= 0xffffffffffffffff && !(var_d + ((msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20]] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + ((msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20]] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                                                                                uint256 var_d = var_d + ((msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20]] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                                                                require(msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] - msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]);
                                                                            }
                                                                        }
                                                                    } else {
                                                                        require(memory[0x20]);
                                                                        address var_a = ecrecover(store_f, store_o, store_k, store_l);
                                                                        require(memory[0x20]);
                                                                        require(address(var_a) == msg.sender, "");
                                                                        if (0 >= var_g) {
                                                                            return ;
                                                                        } else {
                                                                            if (0 < var_g && (0 < var_g && 0 < var_g)) {
                                                                                payable(address(address(var_r))).transfer(var_s);
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            } else {
                                                                if (0xdd62ed3e == msg.data[0] >> 0xe0) {
                                                                    require(msg.data.length - 0x04 < 0x40);
                                                                } else {
                                                                    if (!(0xf2fde38b - (msg.data[0] >> 0xe0))) {
                                                                        require(msg.value);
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
    }
    
    /// @custom:selector    0x70a08231
    /// @custom:signature   Unresolved_70a08231(address arg0, address arg1, uint256 arg2, uint256 arg3) public payable returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_70a08231(address arg0, address arg1, uint256 arg2, uint256 arg3) public payable returns (bytes memory) {
        if (0x06fdde03 == msg.data[0] >> 0xe0) {
            if (store_m / 0x02 < 0x20 != (store_m & 0x01)) {
                if (0x01 == (store_m & 0x01)) {
                    if (!(var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                        uint256 var_d = var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        return abi.encodePacked(var_d + 0x20 - var_d, var_g);
                    }
                } else {
                    if (!(var_d + (0 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (0 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                        uint256 var_d = var_d + (0 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        uint256 var_a = var_d + 0x20 - var_d;
                        return abi.encodePacked(var_a, var_g);
                    }
                }
            }
        } else {
            if (0x095ea7b3 == msg.data[0] >> 0xe0) {
                require(!(arg0 - arg0));
                require(!(arg1 - arg1));
                require(msg.sender != 0, "ERC20: approve from the zero address");
                require(arg0 != 0, "ERC20: approve to the zero address");
                storage_map_a[msg.sender][arg0] = arg1 | 0 & storage_map_a[msg.sender][arg0];
                emit Event_8c5be1e5(msg.sender, arg0, arg1);
                return 0x01;
            } else {
                if (0x18160ddd == msg.data[0] >> 0xe0) {
                    return store_b;
                } else {
                    if (0x23b872dd == msg.data[0] >> 0xe0) {
                        require(!(arg0 - arg0));
                        require(!(arg1 - arg1));
                        require(!(arg2 - arg2));
                        if (storage_map_a[arg0][msg.sender] - type(uint256).max) {
                            require(storage_map_a[arg0][msg.sender] >= arg2, "ERC20: insufficient allowance");
                            if (arg0 == 0) {
                                revert("ERC20: approve from the zero address");
                            } else {
                                revert("ERC20: approve to the zero address");
                            }
                        } else {
                            require(storage_map_c[arg0] >= arg2, "ERC20: transfer amount exceeds balance");
                            storage_map_c[arg0] = storage_map_c[arg0] - arg2 | 0 & storage_map_c[arg0];
                            storage_map_c[arg1] = storage_map_c[arg1] + arg2 | 0 & storage_map_c[arg1];
                            emit Transfer(arg0, arg1, arg2);
                            return 0x01;
                        }
                    } else {
                        if (0x313ce567 == msg.data[0] >> 0xe0) {
                            return 0x12;
                        } else {
                            if (0x39509351 == msg.data[0] >> 0xe0) {
                                require(msg.data.length - 0x04 < 0x40);
                            } else {
                                if (0x70a08231 == msg.data[0] >> 0xe0) {
                                    require(msg.data.length - 0x04 < 0x20);
                                } else {
                                    if (0x715018a6 == msg.data[0] >> 0xe0) {
                                        require(store_e == msg.sender, "Ownable: caller is not the owner");
                                        store_e = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_e;
                                        emit Event_8be0079c(store_e, 0);
                                        return ;
                                    } else {
                                        if (0x7556a6ea == msg.data[0] >> 0xe0) {
                                            require(msg.value);
                                        } else {
                                            if (0x8da5cb5b == msg.data[0] >> 0xe0) {
                                                require(msg.value);
                                            } else {
                                                if (0x95d89b41 == msg.data[0] >> 0xe0) {
                                                    require(msg.value);
                                                } else {
                                                    if (0xa457c2d7 == msg.data[0] >> 0xe0) {
                                                        require(msg.data.length - 0x04 < 0x40);
                                                    } else {
                                                        if (0xa9059cbb == msg.data[0] >> 0xe0) {
                                                            require(msg.data.length - 0x04 < 0x40);
                                                        } else {
                                                            if (0xd11633dc == msg.data[0] >> 0xe0) {
                                                                require(arg0 <= 0xffffffffffffffff);
                                                                if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !((msg.data[0x04 + arg0] * 0x20 + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | (msg.data[0x04 + arg0] * 0x20 + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0)) {
                                                                    uint256 var_d = var_d + (msg.data[0x04 + arg0] * 0x20 + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                                                    if (0x04 + arg0 + 0x20 < 0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] * 0x20) {
                                                                        require(msg.data[0x04 + arg0 + 0x20] <= 0xffffffffffffffff);
                                                                        if (!(var_d + 0x60 > 0xffffffffffffffff | var_d + 0x60 < var_d)) {
                                                                            uint256 var_d = var_d + 0x60;
                                                                            require(!(address(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]) - msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]));
                                                                            require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20] <= 0xffffffffffffffff);
                                                                            if (msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20]] <= 0xffffffffffffffff && !(var_d + ((msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20]] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + ((msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20]] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                                                                                uint256 var_d = var_d + ((msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20]] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                                                                require(msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] - msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]);
                                                                            }
                                                                        }
                                                                    } else {
                                                                        require(memory[0x20]);
                                                                        address var_a = ecrecover(store_f, store_o, store_k, store_l);
                                                                        require(memory[0x20]);
                                                                        require(address(var_a) == msg.sender, "");
                                                                        if (0 >= var_g) {
                                                                            return ;
                                                                        } else {
                                                                            if (0 < var_g && (0 < var_g && 0 < var_g)) {
                                                                                payable(address(address(var_r))).transfer(var_s);
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            } else {
                                                                if (0xdd62ed3e == msg.data[0] >> 0xe0) {
                                                                    require(msg.data.length - 0x04 < 0x40);
                                                                } else {
                                                                    if (!(0xf2fde38b - (msg.data[0] >> 0xe0))) {
                                                                        require(msg.data.length - 0x04 < 0x20);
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
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6(address arg0, address arg1, uint256 arg2) public payable returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_715018a6(address arg0, address arg1, uint256 arg2) public payable returns (bytes memory) {
        if (0x06fdde03 == msg.data[0] >> 0xe0) {
            if (store_m / 0x02 < 0x20 != (store_m & 0x01)) {
                if (0x01 == (store_m & 0x01)) {
                    if (!(var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                        uint256 var_d = var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        return abi.encodePacked(var_d + 0x20 - var_d, var_g);
                    }
                } else {
                    if (!(var_d + (0 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (0 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                        uint256 var_d = var_d + (0 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        uint256 var_a = var_d + 0x20 - var_d;
                        return abi.encodePacked(var_a, var_g);
                    }
                }
            }
        } else {
            if (0x095ea7b3 == msg.data[0] >> 0xe0) {
                require(!(arg0 - arg0));
                require(!(arg1 - arg1));
                require(msg.sender != 0, "ERC20: approve from the zero address");
                require(arg0 != 0, "ERC20: approve to the zero address");
                storage_map_a[msg.sender][arg0] = arg1 | 0 & storage_map_a[msg.sender][arg0];
                emit Event_8c5be1e5(msg.sender, arg0, arg1);
                return 0x01;
            } else {
                if (0x18160ddd == msg.data[0] >> 0xe0) {
                    return store_b;
                } else {
                    if (0x23b872dd == msg.data[0] >> 0xe0) {
                        require(!(arg0 - arg0));
                        require(!(arg1 - arg1));
                        require(!(arg2 - arg2));
                        if (storage_map_a[arg0][msg.sender] - type(uint256).max) {
                            require(storage_map_a[arg0][msg.sender] >= arg2, "ERC20: insufficient allowance");
                            if (arg0 == 0) {
                                revert("ERC20: approve from the zero address");
                            } else {
                                revert("ERC20: approve to the zero address");
                            }
                        } else {
                            require(storage_map_c[arg0] >= arg2, "ERC20: transfer amount exceeds balance");
                            storage_map_c[arg0] = storage_map_c[arg0] - arg2 | 0 & storage_map_c[arg0];
                            storage_map_c[arg1] = storage_map_c[arg1] + arg2 | 0 & storage_map_c[arg1];
                            emit Transfer(arg0, arg1, arg2);
                            return 0x01;
                        }
                    } else {
                        if (0x313ce567 == msg.data[0] >> 0xe0) {
                            return 0x12;
                        } else {
                            if (0x39509351 == msg.data[0] >> 0xe0) {
                                require(msg.data.length - 0x04 < 0x40);
                            } else {
                                if (0x70a08231 == msg.data[0] >> 0xe0) {
                                    require(msg.data.length - 0x04 < 0x20);
                                } else {
                                    if (0x715018a6 == msg.data[0] >> 0xe0) {
                                        require(msg.value);
                                    } else {
                                        if (0x7556a6ea == msg.data[0] >> 0xe0) {
                                            require(memory[0x20]);
                                            address var_a = ecrecover(store_f, store_o, store_k, store_l);
                                            require(memory[0x20]);
                                            require(address(var_a) == msg.sender, "");
                                            if (0 == (address(this).balance == 0)) {
                                                payable(address(msg.sender)).transfer(address(this).balance);
                                            } else {
                                                payable(address(msg.sender)).transfer(address(this).balance);
                                                if (0 == ret0.length) {
                                                    require(success, "");
                                                    return ;
                                                }
                                            }
                                        } else {
                                            if (0x8da5cb5b == msg.data[0] >> 0xe0) {
                                                require(msg.value);
                                            } else {
                                                if (0x95d89b41 == msg.data[0] >> 0xe0) {
                                                    require(msg.value);
                                                } else {
                                                    if (0xa457c2d7 == msg.data[0] >> 0xe0) {
                                                        require(msg.data.length - 0x04 < 0x40);
                                                    } else {
                                                        if (0xa9059cbb == msg.data[0] >> 0xe0) {
                                                            require(msg.data.length - 0x04 < 0x40);
                                                        } else {
                                                            if (0xd11633dc == msg.data[0] >> 0xe0) {
                                                                require(arg0 <= 0xffffffffffffffff);
                                                            } else {
                                                                if (0xdd62ed3e == msg.data[0] >> 0xe0) {
                                                                    require(msg.data.length - 0x04 < 0x40);
                                                                } else {
                                                                    if (!(0xf2fde38b - (msg.data[0] >> 0xe0))) {
                                                                        require(msg.value);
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
    }
    
    /// @custom:selector    0x7556a6ea
    /// @custom:signature   Unresolved_7556a6ea(address arg0, address arg1, uint256 arg2, uint256 arg3) public payable returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_7556a6ea(address arg0, address arg1, uint256 arg2, uint256 arg3) public payable returns (bytes memory) {
        if (0x06fdde03 == msg.data[0] >> 0xe0) {
            if (store_m / 0x02 < 0x20 != (store_m & 0x01)) {
                if (0x01 == (store_m & 0x01)) {
                    if (!(var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                        uint256 var_d = var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        return abi.encodePacked(var_d + 0x20 - var_d, var_g);
                    }
                } else {
                    if (!(var_d + (0 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (0 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                        uint256 var_d = var_d + (0 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        uint256 var_a = var_d + 0x20 - var_d;
                        return abi.encodePacked(var_a, var_g);
                    }
                }
            }
        } else {
            if (0x095ea7b3 == msg.data[0] >> 0xe0) {
                require(!(arg0 - arg0));
                require(!(arg1 - arg1));
                require(msg.sender != 0, "ERC20: approve from the zero address");
                require(arg0 != 0, "ERC20: approve to the zero address");
                storage_map_a[msg.sender][arg0] = arg1 | 0 & storage_map_a[msg.sender][arg0];
                emit Event_8c5be1e5(msg.sender, arg0, arg1);
                return 0x01;
            } else {
                if (0x18160ddd == msg.data[0] >> 0xe0) {
                    return store_b;
                } else {
                    if (0x23b872dd == msg.data[0] >> 0xe0) {
                        require(!(arg0 - arg0));
                        require(!(arg1 - arg1));
                        require(!(arg2 - arg2));
                        if (storage_map_a[arg0][msg.sender] - type(uint256).max) {
                            require(storage_map_a[arg0][msg.sender] >= arg2, "ERC20: insufficient allowance");
                            if (arg0 == 0) {
                                revert("ERC20: approve from the zero address");
                            } else {
                                revert("ERC20: approve to the zero address");
                            }
                        } else {
                            require(storage_map_c[arg0] >= arg2, "ERC20: transfer amount exceeds balance");
                            storage_map_c[arg0] = storage_map_c[arg0] - arg2 | 0 & storage_map_c[arg0];
                            storage_map_c[arg1] = storage_map_c[arg1] + arg2 | 0 & storage_map_c[arg1];
                            emit Transfer(arg0, arg1, arg2);
                            return 0x01;
                        }
                    } else {
                        if (0x313ce567 == msg.data[0] >> 0xe0) {
                            return 0x12;
                        } else {
                            if (0x39509351 == msg.data[0] >> 0xe0) {
                                require(msg.data.length - 0x04 < 0x40);
                            } else {
                                if (0x70a08231 == msg.data[0] >> 0xe0) {
                                    require(msg.data.length - 0x04 < 0x20);
                                } else {
                                    if (0x715018a6 == msg.data[0] >> 0xe0) {
                                        require(store_e == msg.sender, "Ownable: caller is not the owner");
                                        store_e = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_e;
                                        emit Event_8be0079c(store_e, 0);
                                        return ;
                                    } else {
                                        if (0x7556a6ea == msg.data[0] >> 0xe0) {
                                            require(msg.value);
                                        } else {
                                            if (0x8da5cb5b == msg.data[0] >> 0xe0) {
                                                require(msg.value);
                                            } else {
                                                if (0x95d89b41 == msg.data[0] >> 0xe0) {
                                                    require(msg.value);
                                                } else {
                                                    if (0xa457c2d7 == msg.data[0] >> 0xe0) {
                                                        require(msg.data.length - 0x04 < 0x40);
                                                    } else {
                                                        if (0xa9059cbb == msg.data[0] >> 0xe0) {
                                                            require(msg.data.length - 0x04 < 0x40);
                                                        } else {
                                                            if (0xd11633dc == msg.data[0] >> 0xe0) {
                                                                require(arg0 <= 0xffffffffffffffff);
                                                                if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !((msg.data[0x04 + arg0] * 0x20 + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | (msg.data[0x04 + arg0] * 0x20 + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0)) {
                                                                    uint256 var_d = var_d + (msg.data[0x04 + arg0] * 0x20 + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                                                    if (0x04 + arg0 + 0x20 < 0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] * 0x20) {
                                                                        require(msg.data[0x04 + arg0 + 0x20] <= 0xffffffffffffffff);
                                                                        if (!(var_d + 0x60 > 0xffffffffffffffff | var_d + 0x60 < var_d)) {
                                                                            uint256 var_d = var_d + 0x60;
                                                                            require(!(address(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]) - msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]));
                                                                            require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20] <= 0xffffffffffffffff);
                                                                            if (msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20]] <= 0xffffffffffffffff && !(var_d + ((msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20]] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + ((msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20]] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                                                                                uint256 var_d = var_d + ((msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20]] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                                                                require(msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] - msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]);
                                                                            }
                                                                        }
                                                                    } else {
                                                                        require(memory[0x20]);
                                                                        address var_a = ecrecover(store_f, store_o, store_k, store_l);
                                                                        require(memory[0x20]);
                                                                        require(address(var_a) == msg.sender, "");
                                                                        if (0 >= var_g) {
                                                                            return ;
                                                                        } else {
                                                                            if (0 < var_g && (0 < var_g && 0 < var_g)) {
                                                                                payable(address(address(var_r))).transfer(var_s);
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            } else {
                                                                if (0xdd62ed3e == msg.data[0] >> 0xe0) {
                                                                    require(msg.data.length - 0x04 < 0x40);
                                                                } else {
                                                                    if (!(0xf2fde38b - (msg.data[0] >> 0xe0))) {
                                                                        require(msg.value);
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
    }
    
    /// @custom:selector    0x8da5cb5b
    /// @custom:signature   Unresolved_8da5cb5b(address arg0, address arg1, uint256 arg2, uint256 arg3) public payable returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_8da5cb5b(address arg0, address arg1, uint256 arg2, uint256 arg3) public payable returns (bytes memory) {
        if (0x06fdde03 == msg.data[0] >> 0xe0) {
            if (store_m / 0x02 < 0x20 != (store_m & 0x01)) {
                if (0x01 == (store_m & 0x01)) {
                    if (!(var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                        uint256 var_d = var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        return abi.encodePacked(var_d + 0x20 - var_d, var_g);
                    }
                } else {
                    if (!(var_d + (0 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (0 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                        uint256 var_d = var_d + (0 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        uint256 var_a = var_d + 0x20 - var_d;
                        return abi.encodePacked(var_a, var_g);
                    }
                }
            }
        } else {
            if (0x095ea7b3 == msg.data[0] >> 0xe0) {
                require(!(arg0 - arg0));
                require(!(arg1 - arg1));
                require(msg.sender != 0, "ERC20: approve from the zero address");
                require(arg0 != 0, "ERC20: approve to the zero address");
                storage_map_a[msg.sender][arg0] = arg1 | 0 & storage_map_a[msg.sender][arg0];
                emit Event_8c5be1e5(msg.sender, arg0, arg1);
                return 0x01;
            } else {
                if (0x18160ddd == msg.data[0] >> 0xe0) {
                    return store_b;
                } else {
                    if (0x23b872dd == msg.data[0] >> 0xe0) {
                        require(!(arg0 - arg0));
                        require(!(arg1 - arg1));
                        require(!(arg2 - arg2));
                        if (storage_map_a[arg0][msg.sender] - type(uint256).max) {
                            require(storage_map_a[arg0][msg.sender] >= arg2, "ERC20: insufficient allowance");
                            if (arg0 == 0) {
                                revert("ERC20: approve from the zero address");
                            } else {
                                revert("ERC20: approve to the zero address");
                            }
                        } else {
                            require(storage_map_c[arg0] >= arg2, "ERC20: transfer amount exceeds balance");
                            storage_map_c[arg0] = storage_map_c[arg0] - arg2 | 0 & storage_map_c[arg0];
                            storage_map_c[arg1] = storage_map_c[arg1] + arg2 | 0 & storage_map_c[arg1];
                            emit Transfer(arg0, arg1, arg2);
                            return 0x01;
                        }
                    } else {
                        if (0x313ce567 == msg.data[0] >> 0xe0) {
                            return 0x12;
                        } else {
                            if (0x39509351 == msg.data[0] >> 0xe0) {
                                require(msg.data.length - 0x04 < 0x40);
                            } else {
                                if (0x70a08231 == msg.data[0] >> 0xe0) {
                                    require(msg.data.length - 0x04 < 0x20);
                                } else {
                                    if (0x715018a6 == msg.data[0] >> 0xe0) {
                                        require(store_e == msg.sender, "Ownable: caller is not the owner");
                                        store_e = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_e;
                                        emit Event_8be0079c(store_e, 0);
                                        return ;
                                    } else {
                                        if (0x7556a6ea == msg.data[0] >> 0xe0) {
                                            require(msg.value);
                                        } else {
                                            if (0x8da5cb5b == msg.data[0] >> 0xe0) {
                                                require(msg.value);
                                            } else {
                                                if (0x95d89b41 == msg.data[0] >> 0xe0) {
                                                    require(msg.value);
                                                } else {
                                                    if (0xa457c2d7 == msg.data[0] >> 0xe0) {
                                                        require(msg.data.length - 0x04 < 0x40);
                                                    } else {
                                                        if (0xa9059cbb == msg.data[0] >> 0xe0) {
                                                            require(msg.data.length - 0x04 < 0x40);
                                                        } else {
                                                            if (0xd11633dc == msg.data[0] >> 0xe0) {
                                                                require(arg0 <= 0xffffffffffffffff);
                                                                if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !((msg.data[0x04 + arg0] * 0x20 + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | (msg.data[0x04 + arg0] * 0x20 + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0)) {
                                                                    uint256 var_d = var_d + (msg.data[0x04 + arg0] * 0x20 + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                                                    if (0x04 + arg0 + 0x20 < 0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] * 0x20) {
                                                                        require(msg.data[0x04 + arg0 + 0x20] <= 0xffffffffffffffff);
                                                                        if (!(var_d + 0x60 > 0xffffffffffffffff | var_d + 0x60 < var_d)) {
                                                                            uint256 var_d = var_d + 0x60;
                                                                            require(!(address(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]) - msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]));
                                                                            require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20] <= 0xffffffffffffffff);
                                                                            if (msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20]] <= 0xffffffffffffffff && !(var_d + ((msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20]] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + ((msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20]] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                                                                                uint256 var_d = var_d + ((msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20]] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                                                                require(msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] - msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]);
                                                                            }
                                                                        }
                                                                    } else {
                                                                        require(memory[0x20]);
                                                                        address var_a = ecrecover(store_f, store_o, store_k, store_l);
                                                                        require(memory[0x20]);
                                                                        require(address(var_a) == msg.sender, "");
                                                                        if (0 >= var_g) {
                                                                            return ;
                                                                        } else {
                                                                            if (0 < var_g && (0 < var_g && 0 < var_g)) {
                                                                                payable(address(address(var_r))).transfer(var_s);
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            } else {
                                                                if (0xdd62ed3e == msg.data[0] >> 0xe0) {
                                                                    require(msg.data.length - 0x04 < 0x40);
                                                                } else {
                                                                    if (!(0xf2fde38b - (msg.data[0] >> 0xe0))) {
                                                                        require(msg.value);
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
    }
    
    /// @custom:selector    0x95d89b41
    /// @custom:signature   Unresolved_95d89b41(address arg0, address arg1, uint256 arg2, uint256 arg3) public payable returns (string memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_95d89b41(address arg0, address arg1, uint256 arg2, uint256 arg3) public payable returns (string memory) {
        if (0x06fdde03 == msg.data[0] >> 0xe0) {
            if (store_m / 0x02 < 0x20 != (store_m & 0x01)) {
                if (0x01 == (store_m & 0x01)) {
                    if (!(var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                        uint256 var_d = var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        return abi.encodePacked(var_d + 0x20 - var_d, var_g);
                    }
                } else {
                    if (!(var_d + (0 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (0 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                        uint256 var_d = var_d + (0 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        uint256 var_a = var_d + 0x20 - var_d;
                        return abi.encodePacked(var_a, var_g);
                    }
                }
            }
        } else {
            if (0x095ea7b3 == msg.data[0] >> 0xe0) {
                require(!(arg0 - arg0));
                require(!(arg1 - arg1));
                require(msg.sender != 0, "ERC20: approve from the zero address");
                require(arg0 != 0, "ERC20: approve to the zero address");
                storage_map_a[msg.sender][arg0] = arg1 | 0 & storage_map_a[msg.sender][arg0];
                emit Event_8c5be1e5(msg.sender, arg0, arg1);
                return 0x01;
            } else {
                if (0x18160ddd == msg.data[0] >> 0xe0) {
                    return store_b;
                } else {
                    if (0x23b872dd == msg.data[0] >> 0xe0) {
                        require(!(arg0 - arg0));
                        require(!(arg1 - arg1));
                        require(!(arg2 - arg2));
                        if (storage_map_a[arg0][msg.sender] - type(uint256).max) {
                            require(storage_map_a[arg0][msg.sender] >= arg2, "ERC20: insufficient allowance");
                            if (arg0 == 0) {
                                revert("ERC20: approve from the zero address");
                            } else {
                                revert("ERC20: approve to the zero address");
                            }
                        } else {
                            require(storage_map_c[arg0] >= arg2, "ERC20: transfer amount exceeds balance");
                            storage_map_c[arg0] = storage_map_c[arg0] - arg2 | 0 & storage_map_c[arg0];
                            storage_map_c[arg1] = storage_map_c[arg1] + arg2 | 0 & storage_map_c[arg1];
                            emit Transfer(arg0, arg1, arg2);
                            return 0x01;
                        }
                    } else {
                        if (0x313ce567 == msg.data[0] >> 0xe0) {
                            return 0x12;
                        } else {
                            if (0x39509351 == msg.data[0] >> 0xe0) {
                                require(msg.data.length - 0x04 < 0x40);
                            } else {
                                if (0x70a08231 == msg.data[0] >> 0xe0) {
                                    require(msg.data.length - 0x04 < 0x20);
                                } else {
                                    if (0x715018a6 == msg.data[0] >> 0xe0) {
                                        require(store_e == msg.sender, "Ownable: caller is not the owner");
                                        store_e = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_e;
                                        emit Event_8be0079c(store_e, 0);
                                        return ;
                                    } else {
                                        if (0x7556a6ea == msg.data[0] >> 0xe0) {
                                            require(msg.value);
                                        } else {
                                            if (0x8da5cb5b == msg.data[0] >> 0xe0) {
                                                require(msg.value);
                                            } else {
                                                if (0x95d89b41 == msg.data[0] >> 0xe0) {
                                                    require(msg.value);
                                                } else {
                                                    if (0xa457c2d7 == msg.data[0] >> 0xe0) {
                                                        require(msg.data.length - 0x04 < 0x40);
                                                    } else {
                                                        if (0xa9059cbb == msg.data[0] >> 0xe0) {
                                                            require(msg.data.length - 0x04 < 0x40);
                                                        } else {
                                                            if (0xd11633dc == msg.data[0] >> 0xe0) {
                                                                require(arg0 <= 0xffffffffffffffff);
                                                                if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !((msg.data[0x04 + arg0] * 0x20 + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | (msg.data[0x04 + arg0] * 0x20 + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0)) {
                                                                    uint256 var_d = var_d + (msg.data[0x04 + arg0] * 0x20 + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                                                    if (0x04 + arg0 + 0x20 < 0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] * 0x20) {
                                                                        require(msg.data[0x04 + arg0 + 0x20] <= 0xffffffffffffffff);
                                                                        if (!(var_d + 0x60 > 0xffffffffffffffff | var_d + 0x60 < var_d)) {
                                                                            uint256 var_d = var_d + 0x60;
                                                                            require(!(address(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]) - msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]));
                                                                            require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20] <= 0xffffffffffffffff);
                                                                            if (msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20]] <= 0xffffffffffffffff && !(var_d + ((msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20]] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + ((msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20]] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                                                                                uint256 var_d = var_d + ((msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20]] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                                                                require(msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] - msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]);
                                                                            }
                                                                        }
                                                                    } else {
                                                                        require(memory[0x20]);
                                                                        address var_a = ecrecover(store_f, store_o, store_k, store_l);
                                                                        require(memory[0x20]);
                                                                        require(address(var_a) == msg.sender, "");
                                                                        if (0 >= var_g) {
                                                                            return ;
                                                                        } else {
                                                                            if (0 < var_g && (0 < var_g && 0 < var_g)) {
                                                                                payable(address(address(var_r))).transfer(var_s);
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            } else {
                                                                if (0xdd62ed3e == msg.data[0] >> 0xe0) {
                                                                    require(msg.data.length - 0x04 < 0x40);
                                                                } else {
                                                                    if (!(0xf2fde38b - (msg.data[0] >> 0xe0))) {
                                                                        require(msg.value);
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
    }
    
    /// @custom:selector    0xa457c2d7
    /// @custom:signature   Unresolved_a457c2d7(address arg0, address arg1, uint256 arg2, uint256 arg3) public payable returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_a457c2d7(address arg0, address arg1, uint256 arg2, uint256 arg3) public payable returns (bytes memory) {
        if (0x06fdde03 == msg.data[0] >> 0xe0) {
            if (store_m / 0x02 < 0x20 != (store_m & 0x01)) {
                if (0x01 == (store_m & 0x01)) {
                    if (!(var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                        uint256 var_d = var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        return abi.encodePacked(var_d + 0x20 - var_d, var_g);
                    }
                } else {
                    if (!(var_d + (0 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (0 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                        uint256 var_d = var_d + (0 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        uint256 var_a = var_d + 0x20 - var_d;
                        return abi.encodePacked(var_a, var_g);
                    }
                }
            }
        } else {
            if (0x095ea7b3 == msg.data[0] >> 0xe0) {
                require(!(arg0 - arg0));
                require(!(arg1 - arg1));
                require(msg.sender != 0, "ERC20: approve from the zero address");
                require(arg0 != 0, "ERC20: approve to the zero address");
                storage_map_a[msg.sender][arg0] = arg1 | 0 & storage_map_a[msg.sender][arg0];
                emit Event_8c5be1e5(msg.sender, arg0, arg1);
                return 0x01;
            } else {
                if (0x18160ddd == msg.data[0] >> 0xe0) {
                    return store_b;
                } else {
                    if (0x23b872dd == msg.data[0] >> 0xe0) {
                        require(!(arg0 - arg0));
                        require(!(arg1 - arg1));
                        require(!(arg2 - arg2));
                        if (storage_map_a[arg0][msg.sender] - type(uint256).max) {
                            require(storage_map_a[arg0][msg.sender] >= arg2, "ERC20: insufficient allowance");
                            if (arg0 == 0) {
                                revert("ERC20: approve from the zero address");
                            } else {
                                revert("ERC20: approve to the zero address");
                            }
                        } else {
                            require(storage_map_c[arg0] >= arg2, "ERC20: transfer amount exceeds balance");
                            storage_map_c[arg0] = storage_map_c[arg0] - arg2 | 0 & storage_map_c[arg0];
                            storage_map_c[arg1] = storage_map_c[arg1] + arg2 | 0 & storage_map_c[arg1];
                            emit Transfer(arg0, arg1, arg2);
                            return 0x01;
                        }
                    } else {
                        if (0x313ce567 == msg.data[0] >> 0xe0) {
                            return 0x12;
                        } else {
                            if (0x39509351 == msg.data[0] >> 0xe0) {
                                require(msg.data.length - 0x04 < 0x40);
                            } else {
                                if (0x70a08231 == msg.data[0] >> 0xe0) {
                                    require(msg.data.length - 0x04 < 0x20);
                                } else {
                                    if (0x715018a6 == msg.data[0] >> 0xe0) {
                                        require(store_e == msg.sender, "Ownable: caller is not the owner");
                                        store_e = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_e;
                                        emit Event_8be0079c(store_e, 0);
                                        return ;
                                    } else {
                                        if (0x7556a6ea == msg.data[0] >> 0xe0) {
                                            require(msg.value);
                                        } else {
                                            if (0x8da5cb5b == msg.data[0] >> 0xe0) {
                                                require(msg.value);
                                            } else {
                                                if (0x95d89b41 == msg.data[0] >> 0xe0) {
                                                    require(msg.value);
                                                } else {
                                                    if (0xa457c2d7 == msg.data[0] >> 0xe0) {
                                                        require(msg.data.length - 0x04 < 0x40);
                                                    } else {
                                                        if (0xa9059cbb == msg.data[0] >> 0xe0) {
                                                            require(msg.data.length - 0x04 < 0x40);
                                                        } else {
                                                            if (0xd11633dc == msg.data[0] >> 0xe0) {
                                                                require(arg0 <= 0xffffffffffffffff);
                                                                if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !((msg.data[0x04 + arg0] * 0x20 + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | (msg.data[0x04 + arg0] * 0x20 + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0)) {
                                                                    uint256 var_d = var_d + (msg.data[0x04 + arg0] * 0x20 + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                                                    if (0x04 + arg0 + 0x20 < 0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] * 0x20) {
                                                                        require(msg.data[0x04 + arg0 + 0x20] <= 0xffffffffffffffff);
                                                                        if (!(var_d + 0x60 > 0xffffffffffffffff | var_d + 0x60 < var_d)) {
                                                                            uint256 var_d = var_d + 0x60;
                                                                            require(!(address(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]) - msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]));
                                                                            require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20] <= 0xffffffffffffffff);
                                                                            if (msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20]] <= 0xffffffffffffffff && !(var_d + ((msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20]] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + ((msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20]] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                                                                                uint256 var_d = var_d + ((msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20]] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                                                                require(msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] - msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]);
                                                                            }
                                                                        }
                                                                    } else {
                                                                        require(memory[0x20]);
                                                                        address var_a = ecrecover(store_f, store_o, store_k, store_l);
                                                                        require(memory[0x20]);
                                                                        require(address(var_a) == msg.sender, "");
                                                                        if (0 >= var_g) {
                                                                            return ;
                                                                        } else {
                                                                            if (0 < var_g && (0 < var_g && 0 < var_g)) {
                                                                                payable(address(address(var_r))).transfer(var_s);
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            } else {
                                                                if (0xdd62ed3e == msg.data[0] >> 0xe0) {
                                                                    require(msg.data.length - 0x04 < 0x40);
                                                                } else {
                                                                    if (!(0xf2fde38b - (msg.data[0] >> 0xe0))) {
                                                                        require(msg.value);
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
    }
    
    /// @custom:selector    0xa9059cbb
    /// @custom:signature   Unresolved_a9059cbb(address arg0, address arg1, uint256 arg2, uint256 arg3) public payable returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_a9059cbb(address arg0, address arg1, uint256 arg2, uint256 arg3) public payable returns (bytes memory) {
        if (0x06fdde03 == msg.data[0] >> 0xe0) {
            if (store_m / 0x02 < 0x20 != (store_m & 0x01)) {
                if (0x01 == (store_m & 0x01)) {
                    if (!(var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                        uint256 var_d = var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        return abi.encodePacked(var_d + 0x20 - var_d, var_g);
                    }
                } else {
                    if (!(var_d + (0 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (0 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                        uint256 var_d = var_d + (0 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        uint256 var_a = var_d + 0x20 - var_d;
                        return abi.encodePacked(var_a, var_g);
                    }
                }
            }
        } else {
            if (0x095ea7b3 == msg.data[0] >> 0xe0) {
                require(!(arg0 - arg0));
                require(!(arg1 - arg1));
                require(msg.sender != 0, "ERC20: approve from the zero address");
                require(arg0 != 0, "ERC20: approve to the zero address");
                storage_map_a[msg.sender][arg0] = arg1 | 0 & storage_map_a[msg.sender][arg0];
                emit Event_8c5be1e5(msg.sender, arg0, arg1);
                return 0x01;
            } else {
                if (0x18160ddd == msg.data[0] >> 0xe0) {
                    return store_b;
                } else {
                    if (0x23b872dd == msg.data[0] >> 0xe0) {
                        require(!(arg0 - arg0));
                        require(!(arg1 - arg1));
                        require(!(arg2 - arg2));
                        if (storage_map_a[arg0][msg.sender] - type(uint256).max) {
                            require(storage_map_a[arg0][msg.sender] >= arg2, "ERC20: insufficient allowance");
                            if (arg0 == 0) {
                                revert("ERC20: approve from the zero address");
                            } else {
                                revert("ERC20: approve to the zero address");
                            }
                        } else {
                            require(storage_map_c[arg0] >= arg2, "ERC20: transfer amount exceeds balance");
                            storage_map_c[arg0] = storage_map_c[arg0] - arg2 | 0 & storage_map_c[arg0];
                            storage_map_c[arg1] = storage_map_c[arg1] + arg2 | 0 & storage_map_c[arg1];
                            emit Transfer(arg0, arg1, arg2);
                            return 0x01;
                        }
                    } else {
                        if (0x313ce567 == msg.data[0] >> 0xe0) {
                            return 0x12;
                        } else {
                            if (0x39509351 == msg.data[0] >> 0xe0) {
                                require(msg.data.length - 0x04 < 0x40);
                            } else {
                                if (0x70a08231 == msg.data[0] >> 0xe0) {
                                    require(msg.data.length - 0x04 < 0x20);
                                } else {
                                    if (0x715018a6 == msg.data[0] >> 0xe0) {
                                        require(store_e == msg.sender, "Ownable: caller is not the owner");
                                        store_e = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_e;
                                        emit Event_8be0079c(store_e, 0);
                                        return ;
                                    } else {
                                        if (0x7556a6ea == msg.data[0] >> 0xe0) {
                                            require(msg.value);
                                        } else {
                                            if (0x8da5cb5b == msg.data[0] >> 0xe0) {
                                                require(msg.value);
                                            } else {
                                                if (0x95d89b41 == msg.data[0] >> 0xe0) {
                                                    require(msg.value);
                                                } else {
                                                    if (0xa457c2d7 == msg.data[0] >> 0xe0) {
                                                        require(msg.data.length - 0x04 < 0x40);
                                                    } else {
                                                        if (0xa9059cbb == msg.data[0] >> 0xe0) {
                                                            require(msg.data.length - 0x04 < 0x40);
                                                        } else {
                                                            if (0xd11633dc == msg.data[0] >> 0xe0) {
                                                                require(arg0 <= 0xffffffffffffffff);
                                                                if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !((msg.data[0x04 + arg0] * 0x20 + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | (msg.data[0x04 + arg0] * 0x20 + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0)) {
                                                                    uint256 var_d = var_d + (msg.data[0x04 + arg0] * 0x20 + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                                                    if (0x04 + arg0 + 0x20 < 0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] * 0x20) {
                                                                        require(msg.data[0x04 + arg0 + 0x20] <= 0xffffffffffffffff);
                                                                        if (!(var_d + 0x60 > 0xffffffffffffffff | var_d + 0x60 < var_d)) {
                                                                            uint256 var_d = var_d + 0x60;
                                                                            require(!(address(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]) - msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]));
                                                                            require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20] <= 0xffffffffffffffff);
                                                                            if (msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20]] <= 0xffffffffffffffff && !(var_d + ((msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20]] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + ((msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20]] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                                                                                uint256 var_d = var_d + ((msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20]] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                                                                require(msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] - msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]);
                                                                            }
                                                                        }
                                                                    } else {
                                                                        require(memory[0x20]);
                                                                        address var_a = ecrecover(store_f, store_o, store_k, store_l);
                                                                        require(memory[0x20]);
                                                                        require(address(var_a) == msg.sender, "");
                                                                        if (0 >= var_g) {
                                                                            return ;
                                                                        } else {
                                                                            if (0 < var_g && (0 < var_g && 0 < var_g)) {
                                                                                payable(address(address(var_r))).transfer(var_s);
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            } else {
                                                                if (0xdd62ed3e == msg.data[0] >> 0xe0) {
                                                                    require(msg.data.length - 0x04 < 0x40);
                                                                } else {
                                                                    if (!(0xf2fde38b - (msg.data[0] >> 0xe0))) {
                                                                        require(msg.value);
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
    }
    
    /// @custom:selector    0xd11633dc
    /// @custom:signature   Unresolved_d11633dc(address arg0, address arg1, uint256 arg2) public payable returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_d11633dc(address arg0, address arg1, uint256 arg2) public payable returns (bytes memory) {
        if (0x06fdde03 == msg.data[0] >> 0xe0) {
            if (store_m / 0x02 < 0x20 != (store_m & 0x01)) {
                if (0x01 == (store_m & 0x01)) {
                    if (!(var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                        uint256 var_d = var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        return abi.encodePacked(var_d + 0x20 - var_d, var_g);
                    }
                } else {
                    if (!(var_d + (0 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (0 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                        uint256 var_d = var_d + (0 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        uint256 var_a = var_d + 0x20 - var_d;
                        return abi.encodePacked(var_a, var_g);
                    }
                }
            }
        } else {
            if (0x095ea7b3 == msg.data[0] >> 0xe0) {
                require(!(arg0 - arg0));
                require(!(arg1 - arg1));
                require(msg.sender != 0, "ERC20: approve from the zero address");
                require(arg0 != 0, "ERC20: approve to the zero address");
                storage_map_a[msg.sender][arg0] = arg1 | 0 & storage_map_a[msg.sender][arg0];
                emit Event_8c5be1e5(msg.sender, arg0, arg1);
                return 0x01;
            } else {
                if (0x18160ddd == msg.data[0] >> 0xe0) {
                    return store_b;
                } else {
                    if (0x23b872dd == msg.data[0] >> 0xe0) {
                        require(!(arg0 - arg0));
                        require(!(arg1 - arg1));
                        require(!(arg2 - arg2));
                        if (storage_map_a[arg0][msg.sender] - type(uint256).max) {
                            require(storage_map_a[arg0][msg.sender] >= arg2, "ERC20: insufficient allowance");
                            if (arg0 == 0) {
                                revert("ERC20: approve from the zero address");
                            } else {
                                revert("ERC20: approve to the zero address");
                            }
                        } else {
                            require(storage_map_c[arg0] >= arg2, "ERC20: transfer amount exceeds balance");
                            storage_map_c[arg0] = storage_map_c[arg0] - arg2 | 0 & storage_map_c[arg0];
                            storage_map_c[arg1] = storage_map_c[arg1] + arg2 | 0 & storage_map_c[arg1];
                            emit Transfer(arg0, arg1, arg2);
                            return 0x01;
                        }
                    } else {
                        if (0x313ce567 == msg.data[0] >> 0xe0) {
                            return 0x12;
                        } else {
                            if (0x39509351 == msg.data[0] >> 0xe0) {
                                require(msg.data.length - 0x04 < 0x40);
                            } else {
                                if (0x70a08231 == msg.data[0] >> 0xe0) {
                                    require(msg.data.length - 0x04 < 0x20);
                                } else {
                                    if (0x715018a6 == msg.data[0] >> 0xe0) {
                                        require(store_e == msg.sender, "Ownable: caller is not the owner");
                                        store_e = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_e;
                                        emit Event_8be0079c(store_e, 0);
                                        return ;
                                    } else {
                                        if (0x7556a6ea == msg.data[0] >> 0xe0) {
                                            require(msg.value);
                                        } else {
                                            if (0x8da5cb5b == msg.data[0] >> 0xe0) {
                                                require(msg.value);
                                            } else {
                                                if (0x95d89b41 == msg.data[0] >> 0xe0) {
                                                    require(msg.value);
                                                } else {
                                                    if (0xa457c2d7 == msg.data[0] >> 0xe0) {
                                                        require(msg.data.length - 0x04 < 0x40);
                                                    } else {
                                                        if (0xa9059cbb == msg.data[0] >> 0xe0) {
                                                            require(msg.data.length - 0x04 < 0x40);
                                                        } else {
                                                            if (0xd11633dc == msg.data[0] >> 0xe0) {
                                                                require(arg0 <= 0xffffffffffffffff);
                                                            } else {
                                                                if (0xdd62ed3e == msg.data[0] >> 0xe0) {
                                                                    require(msg.data.length - 0x04 < 0x40);
                                                                } else {
                                                                    if (0xf2fde38b - (msg.data[0] >> 0xe0)) {
                                                                        if (!msg.data.length) {
                                                                            uint256 var_c = 0x20 + 0x04 - 0x20;
                                                                            if (!((0x20 + 0x04 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | (0x20 + 0x04 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0)) {
                                                                                uint256 var_d = var_d + (var_d + 0x20 + 0x04 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                                                                (bool success, bytes memory ret0) = address(0xca11bde05977b3631167028862be2a173976ca11).getLastBlockHash(); // call
                                                                                if (0 == ret0.length) {
                                                                                    require(success);
                                                                                    require(0x80 + var_n - 0x80 >= 0x20);
                                                                                    require(!(var_c - var_c));
                                                                                    if (0 <= 0x88b8) {
                                                                                        emit Event_2a829c0f(msg.sender, msg.value, block.timestamp);
                                                                                        if (0x88b8 > 0 && gasleft() - gasleft() <= gasleft() && (gasleft() - gasleft() < 0x88b8 && (0 <= 0x01 && !(var_d + (var_d + 0x20 + 0x20 + 0x20 + 0x14 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + 0x20 + 0x20 + 0x20 + 0x14 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)))) {
                                                                                            uint256 var_d = var_d + (var_d + 0x20 + 0x20 + 0x20 + 0x14 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                                                                        }
                                                                                    }
                                                                                } else {
                                                                                    if (ret0.length <= 0xffffffffffffffff && !(var_d + ((ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + ((ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                                                                                        require(!success);
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    } else {
                                                                        require(msg.value);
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
    }
    
    /// @custom:selector    0xdd62ed3e
    /// @custom:signature   Unresolved_dd62ed3e(address arg0, address arg1, uint256 arg2, uint256 arg3) public payable returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_dd62ed3e(address arg0, address arg1, uint256 arg2, uint256 arg3) public payable returns (bytes memory) {
        if (0x06fdde03 == msg.data[0] >> 0xe0) {
            if (store_m / 0x02 < 0x20 != (store_m & 0x01)) {
                if (0x01 == (store_m & 0x01)) {
                    if (!(var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                        uint256 var_d = var_d + (var_d + 0x20 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        return abi.encodePacked(var_d + 0x20 - var_d, var_g);
                    }
                } else {
                    if (!(var_d + (0 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + (0 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                        uint256 var_d = var_d + (0 - var_d + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        uint256 var_a = var_d + 0x20 - var_d;
                        return abi.encodePacked(var_a, var_g);
                    }
                }
            }
        } else {
            if (0x095ea7b3 == msg.data[0] >> 0xe0) {
                require(!(arg0 - arg0));
                require(!(arg1 - arg1));
                require(msg.sender != 0, "ERC20: approve from the zero address");
                require(arg0 != 0, "ERC20: approve to the zero address");
                storage_map_a[msg.sender][arg0] = arg1 | 0 & storage_map_a[msg.sender][arg0];
                emit Event_8c5be1e5(msg.sender, arg0, arg1);
                return 0x01;
            } else {
                if (0x18160ddd == msg.data[0] >> 0xe0) {
                    return store_b;
                } else {
                    if (0x23b872dd == msg.data[0] >> 0xe0) {
                        require(!(arg0 - arg0));
                        require(!(arg1 - arg1));
                        require(!(arg2 - arg2));
                        if (storage_map_a[arg0][msg.sender] - type(uint256).max) {
                            require(storage_map_a[arg0][msg.sender] >= arg2, "ERC20: insufficient allowance");
                            if (arg0 == 0) {
                                revert("ERC20: approve from the zero address");
                            } else {
                                revert("ERC20: approve to the zero address");
                            }
                        } else {
                            require(storage_map_c[arg0] >= arg2, "ERC20: transfer amount exceeds balance");
                            storage_map_c[arg0] = storage_map_c[arg0] - arg2 | 0 & storage_map_c[arg0];
                            storage_map_c[arg1] = storage_map_c[arg1] + arg2 | 0 & storage_map_c[arg1];
                            emit Transfer(arg0, arg1, arg2);
                            return 0x01;
                        }
                    } else {
                        if (0x313ce567 == msg.data[0] >> 0xe0) {
                            return 0x12;
                        } else {
                            if (0x39509351 == msg.data[0] >> 0xe0) {
                                require(msg.data.length - 0x04 < 0x40);
                            } else {
                                if (0x70a08231 == msg.data[0] >> 0xe0) {
                                    require(msg.data.length - 0x04 < 0x20);
                                } else {
                                    if (0x715018a6 == msg.data[0] >> 0xe0) {
                                        require(store_e == msg.sender, "Ownable: caller is not the owner");
                                        store_e = 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_e;
                                        emit Event_8be0079c(store_e, 0);
                                        return ;
                                    } else {
                                        if (0x7556a6ea == msg.data[0] >> 0xe0) {
                                            require(msg.value);
                                        } else {
                                            if (0x8da5cb5b == msg.data[0] >> 0xe0) {
                                                require(msg.value);
                                            } else {
                                                if (0x95d89b41 == msg.data[0] >> 0xe0) {
                                                    require(msg.value);
                                                } else {
                                                    if (0xa457c2d7 == msg.data[0] >> 0xe0) {
                                                        require(msg.data.length - 0x04 < 0x40);
                                                    } else {
                                                        if (0xa9059cbb == msg.data[0] >> 0xe0) {
                                                            require(msg.data.length - 0x04 < 0x40);
                                                        } else {
                                                            if (0xd11633dc == msg.data[0] >> 0xe0) {
                                                                require(arg0 <= 0xffffffffffffffff);
                                                                if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && !((msg.data[0x04 + arg0] * 0x20 + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | (msg.data[0x04 + arg0] * 0x20 + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < 0)) {
                                                                    uint256 var_d = var_d + (msg.data[0x04 + arg0] * 0x20 + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                                                    if (0x04 + arg0 + 0x20 < 0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] * 0x20) {
                                                                        require(msg.data[0x04 + arg0 + 0x20] <= 0xffffffffffffffff);
                                                                        if (!(var_d + 0x60 > 0xffffffffffffffff | var_d + 0x60 < var_d)) {
                                                                            uint256 var_d = var_d + 0x60;
                                                                            require(!(address(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]) - msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]));
                                                                            require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20] <= 0xffffffffffffffff);
                                                                            if (msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20]] <= 0xffffffffffffffff && !(var_d + ((msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20]] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_d + ((msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20]] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_d)) {
                                                                                uint256 var_d = var_d + ((msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20]] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                                                                                require(msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] - msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]);
                                                                            }
                                                                        }
                                                                    } else {
                                                                        require(memory[0x20]);
                                                                        address var_a = ecrecover(store_f, store_o, store_k, store_l);
                                                                        require(memory[0x20]);
                                                                        require(address(var_a) == msg.sender, "");
                                                                        if (0 >= var_g) {
                                                                            return ;
                                                                        } else {
                                                                            if (0 < var_g && (0 < var_g && 0 < var_g)) {
                                                                                payable(address(address(var_r))).transfer(var_s);
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            } else {
                                                                if (0xdd62ed3e == msg.data[0] >> 0xe0) {
                                                                    require(msg.data.length - 0x04 < 0x40);
                                                                } else {
                                                                    if (!(0xf2fde38b - (msg.data[0] >> 0xe0))) {
                                                                        require(msg.value);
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
    }
}