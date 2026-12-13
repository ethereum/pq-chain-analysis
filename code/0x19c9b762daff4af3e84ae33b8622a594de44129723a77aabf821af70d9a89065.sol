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
    uint256 public constant DEST = 854714181106634014830320546576971937276227115872;
    uint256 public constant FORWARD_GAS = 100000;
    uint256 public constant GAS_RESERVE = 0;
    uint256 public constant MAX_RESERVE = 1000000000000000000;
    uint256 public constant MIN_FORWARD_GAS = 10000;
    uint256 public constant MIN_SWEEP_GAS = 30000;
    uint256 public constant SWEEP_GAS = 90000;
    uint256 public constant TOKEN0 = 1248875146012964071876423320777688075155124985543;
    uint256 public constant TOKEN1 = 917551056842671309452305380979543736893630245704;
    uint256 public constant TOKEN2 = 611382286831621467233887798921843936019654057231;
    uint256 public constant unresolved_25bf28ec = 500000;
    bytes public constant unresolved_54fd4d50 = 0xBytes([65, 117, 116, 111, 70, 111, 114, 119, 97, 114, 100, 101, 114, 69, 120, 101, 99, 117, 116, 111, 114, 46, 51, 46, 51]);
    
    error CustomError_00000000();
    event BatchExecuted(uint256, uint256);
    event Event_ee08e32b();
    event TokenSwept(address, uint256);
    
    /// @custom:selector    0x6b9f96ea
    /// @custom:signature   flush() public
    function flush() public {
        if (address(this).balance > 0) {
            if (address(this).balance <= address(this).balance) {
                uint256 var_a = 0x20 + var_a;
                payable(address(0x95b6b59ca57825eb85ff8c37242acd3fffba5b60)).transfer(address(this).balance);
            }
        } else {
            if (0x6b175474e89094c44da98b954eedeac495271d0f) {
                if (0 - address(0x6b175474e89094c44da98b954eedeac495271d0f).code.length) {
                    uint256 var_a = var_a + 0x44;
                    (bool success, bytes memory ret0) = address(0x6b175474e89094c44da98b954eedeac495271d0f).Unresolved_70a08231(address(this)); // staticcall
                    if (!success) {
                        if (success) {
                            if (0 - 0x4e487b7100000000000000000000000000000000000000000000000000000000) {
                                (bool success, bytes memory ret0) = address(0x6b175474e89094c44da98b954eedeac495271d0f).Unresolved_a9059cbb(0x95b6b59ca57825eb85ff8c37242acd3fffba5b60); // call
                                if (!success) {
                                    if (success) {
                                        emit TokenSwept(0x6b175474e89094c44da98b954eedeac495271d0f, 0x4e487b7100000000000000000000000000000000000000000000000000000000);
                                    } else {
                                        require(!0, CustomError_096dc0e1());
                                        emit Event_ee08e32b(0x6b175474e89094c44da98b954eedeac495271d0f);
                                    }
                                } else {
                                    emit TokenSwept(0x6b175474e89094c44da98b954eedeac495271d0f, 0x4e487b7100000000000000000000000000000000000000000000000000000000);
                                }
                            }
                        } else {
                            require(!0, CustomError_096dc0e1());
                            emit Event_ee08e32b(0x6b175474e89094c44da98b954eedeac495271d0f);
                        }
                    }
                } else {
                    require(!0, CustomError_096dc0e1());
                    emit Event_ee08e32b(0x6b175474e89094c44da98b954eedeac495271d0f);
                }
            }
        }
    }
    
    /// @custom:selector    0x01681a62
    /// @custom:signature   sweep(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function sweep(address arg0) public {
        require(true);
        if (0 - arg0.code.length) {
            if (gasleft() <= gasleft()) {
                uint256 var_c = var_c + 0x44;
                (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(address(this)); // staticcall
                if (!success) {
                    if (success) {
                        if (0 - var_f) {
                            uint256 var_c = var_c + 0x64;
                            (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(0x95b6b59ca57825eb85ff8c37242acd3fffba5b60); // call
                            if (!success) {
                                if (success) {
                                    emit TokenSwept(arg0, var_f);
                                } else {
                                    require(!0x01, CustomError_096dc0e1());
                                    emit Event_ee08e32b(arg0);
                                }
                            } else {
                                emit TokenSwept(arg0, var_f);
                            }
                        }
                    } else {
                        require(!0x01, CustomError_096dc0e1());
                        emit Event_ee08e32b(arg0);
                    }
                }
            } else {
                uint256 var_c = var_c + 0x44;
                (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(address(this)); // staticcall
                if (!success && 0 - var_f) {
                    (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(0x95b6b59ca57825eb85ff8c37242acd3fffba5b60); // call
                    if (!success) {
                        if (success) {
                            emit TokenSwept(arg0, var_f);
                        } else {
                            require(!0x01, CustomError_096dc0e1());
                            emit Event_ee08e32b(arg0);
                        }
                    } else {
                        emit TokenSwept(arg0, var_f);
                    }
                }
            }
        } else {
            require(!0x01, CustomError_096dc0e1());
            emit Event_ee08e32b(arg0);
        }
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_01ffc9a7(uint32 arg0) public pure returns (bool) {
        require(arg0 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000));
        if ((arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000) {
            return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x01ffc9a700000000000000000000000000000000000000000000000000000000;
        } else {
            return (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000) == 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
        }
    }
    
    /// @custom:selector    0x0c3abb81
    /// @custom:signature   Unresolved_0c3abb81(uint256 arg0, uint256 arg1, uint32 arg2, uint256 arg3, uint256 arg4) public payable returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint32", "bytes4", "int32"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_0c3abb81(uint256 arg0, uint256 arg1, uint32 arg2, uint256 arg3, uint256 arg4) public payable returns (bytes memory) {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(address(this) == msg.sender, CustomError_82b42900());
        require(0 - msg.data[0x04 + arg0], CustomError_5c52a868());
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff) {
            if (0 >= msg.data[0x04 + arg0]) {
                emit BatchExecuted(msg.data[0x04 + arg0], 0);
                return abi.encodePacked(0x20, var_f);
            } else {
                if (0 < msg.data[0x04 + arg0]) {
                    require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff81);
                    require(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x60] < msg.data.length - (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                    require(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x60]] <= 0xffffffffffffffff);
                    require(0x20 + (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x60]) <= msg.data.length - msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x60]]);
                    if (0xa9059cbb00000000000000000000000000000000000000000000000000000000 == (msg.data[0x20 + (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x60])] & 0xffffffff00000000000000000000000000000000000000000000000000000000) && !(msg.data[0x20 + (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20))] - type(uint256).max)) {
                        require(0xa9059cbb00000000000000000000000000000000000000000000000000000000 != (msg.data[0x20 + (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x60])] & 0xffffffff00000000000000000000000000000000000000000000000000000000), CustomError_335a98e2());
                        if (!msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x40]) {
                            if (!msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x40]) {
                                require(msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x20 - (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)) >= 0x20);
                                require(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)] == address(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)]));
                            }
                        } else {
                            if (msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x40] <= gasleft()) {
                                require(msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x20 - (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)) >= 0x20);
                                require(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)] == address(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)]));
                            } else {
                                require(msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x20 - (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)) >= 0x20);
                                require(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)] == address(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)]));
                                uint256 var_f = msg.data[0x20 + (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x60]):0x20 + (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x60]) + msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x60]]];
                                payable(address(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)])).transfer(address(this).balance);
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x150b7a02
    /// @custom:signature   Unresolved_150b7a02(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_150b7a02(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x1626ba7e
    /// @custom:signature   Unresolved_1626ba7e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_1626ba7e(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public returns (uint256) {
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        if (msg.data[0x04 + arg1] == 0x41) {
            if (msg.data[0x04 + arg1 + 0x20 + 0x40] >= 0x1b) {
                if (0x1b == uint8(msg.data[0x04 + arg1 + 0x20 + 0x40])) {
                    if (msg.data[0x04 + arg1 + 0x20 + 0x20] <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                        require(memory[0x20]);
                        if (!address(var_h)) {
                            if (address(var_h)) {
                                return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
                            } else {
                                return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                            }
                        } else {
                            if (address(this) == address(var_h)) {
                                return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
                            } else {
                                return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                            }
                        }
                    } else {
                        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                    }
                } else {
                    return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                }
            } else {
                if (0x1b + uint8(msg.data[0x04 + arg1 + 0x20 + 0x40]) <= 0xff) {
                    if (0x1b == uint8(0x1b + uint8(msg.data[0x04 + arg1 + 0x20 + 0x40]))) {
                        if (msg.data[0x04 + arg1 + 0x20 + 0x20] <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                            require(memory[0x20]);
                            if (!address(var_h)) {
                                if (address(var_h)) {
                                    return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
                                } else {
                                    return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                                }
                            } else {
                                if (address(this) == address(var_h)) {
                                    return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
                                } else {
                                    return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                                }
                            }
                        } else {
                            return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                        }
                    } else {
                        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
                    }
                }
            }
        } else {
            return 0xffffffff00000000000000000000000000000000000000000000000000000000;
        }
    }
    
    /// @custom:selector    0x398f3653
    /// @custom:signature   Unresolved_398f3653(uint256 arg0, uint256 arg1, uint32 arg2, uint256 arg3, uint256 arg4) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint32", "bytes4", "int32"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_398f3653(uint256 arg0, uint256 arg1, uint32 arg2, uint256 arg3, uint256 arg4) public payable {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(address(this) == msg.sender, CustomError_82b42900());
        require(0 - msg.data[0x04 + arg0], CustomError_5c52a868());
        if (0 >= msg.data[0x04 + arg0]) {
            emit BatchExecuted(msg.data[0x04 + arg0], 0);
        } else {
            if (0 < msg.data[0x04 + arg0]) {
                require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff81);
                require(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x60] < msg.data.length - (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                require(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x60]] <= 0xffffffffffffffff);
                require(0x20 + (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x60]) <= msg.data.length - msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x60]]);
                if (0xa9059cbb00000000000000000000000000000000000000000000000000000000 == (msg.data[0x20 + (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x60])] & 0xffffffff00000000000000000000000000000000000000000000000000000000) && !(msg.data[0x20 + (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20))] - type(uint256).max)) {
                    require(0xa9059cbb00000000000000000000000000000000000000000000000000000000 != (msg.data[0x20 + (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x60])] & 0xffffffff00000000000000000000000000000000000000000000000000000000), CustomError_335a98e2());
                    if (!msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x40]) {
                        if (!msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x40]) {
                            require(msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x20 - (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)) >= 0x20);
                            require(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)] == address(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)]));
                        }
                    } else {
                        if (msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x40] <= gasleft()) {
                            require(msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x20 - (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)) >= 0x20);
                            require(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)] == address(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)]));
                        } else {
                            require(msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x20 - (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)) >= 0x20);
                            require(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)] == address(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)]));
                            payable(address(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)])).transfer(address(this).balance);
                            if (!success) {
                                if (!success) {
                                    require(success, CustomError_3f9a3b48());
                                } else {
                                    require(0x01 == 0x4e487b7100000000000000000000000000000000000000000000000000000000, CustomError_3f9a3b48());
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xbc197c81
    /// @custom:signature   Unresolved_bc197c81(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_bc197c81(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xf23a6e61
    /// @custom:signature   Unresolved_f23a6e61(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f23a6e61(address arg0) public pure {
        require(true);
    }
}