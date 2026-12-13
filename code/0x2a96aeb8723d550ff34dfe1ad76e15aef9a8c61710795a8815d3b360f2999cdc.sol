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
    uint256 public constant manager = 613005734277668447402322955418898299328964586553;
    uint256 public constant poolAddress = 613005734277668447402322955418898299328964586553;
    uint256 public constant trader = 613005734277668447402322955418898299328964586553;
    uint256 public constant unresolved_dbf298aa = 300;
    uint256 public constant usdt = 1248875146012964071876423320777688075155124985543;
    
    uint256 store_n; // storage slot: 0x9b779b17422d0df92223018b32b4d1fa46e071723d6817e2486d003becc55f00
    bytes32 store_l; // storage slot: 0xa16a46d94261c7517cc8ff89f61c0ce93598e3c849801011dee649a6a557d100
    uint256 public maxVolume; // storage slot: 0xb74652a9cb628437133d259e7e353491b00aa1555b3e9bedf93c39aa8086e700
    uint256 public minVolume; // storage slot: 0xb74652a9cb628437133d259e7e353491b00aa1555b3e9bedf93c39aa8086e701
    address public oracle; // storage slot: 0xb74652a9cb628437133d259e7e353491b00aa1555b3e9bedf93c39aa8086e702
    bytes32 store_g; // storage slot: 0xb74652a9cb628437133d259e7e353491b00aa1555b3e9bedf93c39aa8086e702
    uint256 public unresolved_e3f88205; // storage slot: 0xb74652a9cb628437133d259e7e353491b00aa1555b3e9bedf93c39aa8086e705
    uint256 public solverCount; // storage slot: 0xb74652a9cb628437133d259e7e353491b00aa1555b3e9bedf93c39aa8086e707
    uint256 public executorCount; // storage slot: 0xb74652a9cb628437133d259e7e353491b00aa1555b3e9bedf93c39aa8086e709
    bytes32 store_k; // storage slot: var_a
    uint8 store_j; // storage slot: var_a
    
    mapping(address => bytes32) storage_map_a; // storage slot: 0xb74652a9cb628437133d259e7e353491b00aa1555b3e9bedf93c39aa8086e704
    mapping(address => bytes32) storage_map_m; // storage slot: 0xb74652a9cb628437133d259e7e353491b00aa1555b3e9bedf93c39aa8086e706
    mapping(address => bytes32) storage_map_b; // storage slot: 0xb74652a9cb628437133d259e7e353491b00aa1555b3e9bedf93c39aa8086e708
    
    error CustomError_00000000();
    event BaseTokenUpdated(address, bool);
    event Event_3a1ffaaf();
    event Event_5db9ee0a();
    event Event_62e78cea();
    event Event_ca51becf();
    event ExecutorUpdated(address, bool);
    event OracleUpdated(address, address);
    event SolverUpdated(address, bool);
    
    /// @custom:selector    0x4e618ee4
    /// @custom:signature   allowedBaseTokens(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function allowedBaseTokens(address arg0) public view returns (bool) {
        require(true);
        return storage_map_a[arg0].field_0;
    }
    
    /// @custom:selector    0x37cb6736
    /// @custom:signature   allowedExecutors(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function allowedExecutors(address arg0) public view returns (bool) {
        require(true);
        return storage_map_b[arg0].field_0;
    }
    
    /// @custom:selector    0x7adbf973
    /// @custom:signature   setOracle(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setOracle(address arg0) public {
        require(true);
        require(0x6b6020b829a4aacc4a82e3a4cd84c8ee570fec39 == address(this), CustomError_5b8a9fbc());
        require(0x6b6020b829a4aacc4a82e3a4cd84c8ee570fec39 == msg.sender, CustomError_2a19e833());
        require(arg0, CustomError_e6c4247b());
        store_g = arg0 | store_g & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit OracleUpdated(oracle, arg0);
    }
    
    /// @custom:selector    0x1d81839d
    /// @custom:signature   Unresolved_1d81839d(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_1d81839d(uint256 arg0) public {
        require(0x6b6020b829a4aacc4a82e3a4cd84c8ee570fec39 == address(this), CustomError_5b8a9fbc());
        require(0x6b6020b829a4aacc4a82e3a4cd84c8ee570fec39 == msg.sender, CustomError_2a19e833());
        require(0 - arg0, CustomError_9c194226());
        unresolved_e3f88205 = arg0;
        emit Event_ca51becf(unresolved_e3f88205, arg0);
    }
    
    /// @custom:selector    0x1e1bff3f
    /// @custom:signature   Unresolved_1e1bff3f(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_1e1bff3f(address arg0, uint256 arg1) public {
        require(true);
        require(0x6b6020b829a4aacc4a82e3a4cd84c8ee570fec39 == address(this), CustomError_5b8a9fbc());
        require(0x6b6020b829a4aacc4a82e3a4cd84c8ee570fec39 == msg.sender, CustomError_2a19e833());
        require(arg0, CustomError_e6c4247b());
        if (arg1 == storage_map_b[arg0].field_0) {
            emit ExecutorUpdated(arg0, arg1);
        } else {
            storage_map_b[arg0] = arg1 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_b[arg0];
            if (!arg1) {
                if (executorCount) {
                    executorCount += type(uint256).max;
                    emit ExecutorUpdated(arg0, arg1);
                }
            } else {
                if (executorCount + 0x01) {
                    executorCount += 0x01;
                    emit ExecutorUpdated(arg0, arg1);
                }
            }
        }
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   Unresolved_3f4ba83a() public
    function Unresolved_3f4ba83a() public {
        require(0x6b6020b829a4aacc4a82e3a4cd84c8ee570fec39 == address(this), CustomError_5b8a9fbc());
        require(0x6b6020b829a4aacc4a82e3a4cd84c8ee570fec39 == msg.sender, CustomError_2a19e833());
        if (executorCount && !oracle.code.length) {
            require(!oracle.code.length, CustomError_6af49cf3());
            require(oracle.code.length, CustomError_6af49cf3());
            require(store_j, CustomError_8dfc202b());
            store_k = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_k;
            emit Event_5db9ee0a(msg.sender);
        }
    }
    
    /// @custom:selector    0x569f6e71
    /// @custom:signature   Unresolved_569f6e71(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_569f6e71(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x5c975abb
    /// @custom:signature   Unresolved_5c975abb() public view returns (bool)
    function Unresolved_5c975abb() public view returns (bool) {
        return store_j;
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   Unresolved_8456cb59() public
    function Unresolved_8456cb59() public {
        require(0x6b6020b829a4aacc4a82e3a4cd84c8ee570fec39 == address(this), CustomError_5b8a9fbc());
        require(0x6b6020b829a4aacc4a82e3a4cd84c8ee570fec39 == msg.sender, CustomError_2a19e833());
        require(!store_j, CustomError_d93c0665());
        store_k = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_k;
        emit Event_62e78cea(msg.sender);
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   Unresolved_84b0196e() public view returns (uint256)
    function Unresolved_84b0196e() public view returns (uint256) {
        require(!store_l, "EIP712: Uninitialized");
        uint256 var_a = var_a + 0x20;
        return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, var_a + 0xe0 + (var_j + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 - var_a, block.chainid, address(this), 0, var_a + 0xe0 + (var_j + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + (var_j + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 - var_a, var_j, var_j, var_j);
    }
    
    /// @custom:selector    0xb0d38c6d
    /// @custom:signature   Unresolved_b0d38c6d(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_b0d38c6d(uint256 arg0, uint256 arg1) public {
        require(0x6b6020b829a4aacc4a82e3a4cd84c8ee570fec39 == address(this), CustomError_5b8a9fbc());
        require(0x6b6020b829a4aacc4a82e3a4cd84c8ee570fec39 == msg.sender, CustomError_2a19e833());
        if (!arg0) {
            require(arg0, CustomError_07ade292());
        } else {
            require(arg0 <= arg1, CustomError_07ade292());
        }
        minVolume = arg0;
        maxVolume = arg1;
        emit Event_3a1ffaaf(arg0, arg1);
    }
    
    /// @custom:selector    0xb23e3014
    /// @custom:signature   Unresolved_b23e3014(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_b23e3014(address arg0, uint256 arg1) public {
        require(true);
        require(0x6b6020b829a4aacc4a82e3a4cd84c8ee570fec39 == address(this), CustomError_5b8a9fbc());
        require(0x6b6020b829a4aacc4a82e3a4cd84c8ee570fec39 == msg.sender, CustomError_2a19e833());
        if (!arg0) {
            require(arg0, CustomError_e6c4247b());
        } else {
            require(arg0 != 0xdac17f958d2ee523a2206206994597c13d831ec7, CustomError_e6c4247b());
        }
        storage_map_a[arg0] = arg1 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_a[arg0];
        emit BaseTokenUpdated(arg0, arg1);
    }
    
    /// @custom:selector    0xc5b7539f
    /// @custom:signature   Unresolved_c5b7539f(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_c5b7539f(address arg0) public view returns (bool) {
        require(true);
        return storage_map_m[arg0].field_0;
    }
    
    /// @custom:selector    0xc8ce4cb6
    /// @custom:signature   Unresolved_c8ce4cb6(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, address arg4) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_c8ce4cb6(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, address arg4) public {
        require(arg0 <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data.length > 0x04 + arg1 + 0x1f);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(arg2 < 0x02);
        require(true);
        require(0x6b6020b829a4aacc4a82e3a4cd84c8ee570fec39 == address(this), CustomError_5b8a9fbc());
        require(storage_map_m[tx.origin].field_0, CustomError_c139eabd());
        require(storage_map_b[msg.sender].field_0, CustomError_5cf20d63());
        require(!store_j, CustomError_d93c0665());
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe + store_n, CustomError_3ee5aeb5());
        store_n = 0x02;
        if (executorCount && !oracle.code.length) {
            require(!oracle.code.length, CustomError_6af49cf3());
            require(oracle.code.length, CustomError_6af49cf3());
            require(arg4, CustomError_e6c4247b());
            require(0x04 + arg0 + 0x40 - (0x04 + arg0 + 0x20) >= 0x20);
            require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
            require(0x04 + arg0 + 0x20 - (0x04 + arg0) >= 0x20);
            require(msg.data[0x04 + arg0] == address(msg.data[0x04 + arg0]));
            require(block.timestamp <= msg.data[0x80 + (0x04 + arg0)], "Orderbook expired");
            if (block.timestamp <= unresolved_e3f88205 + block.timestamp) {
                require(msg.data[0x80 + (0x04 + arg0)] <= unresolved_e3f88205 + block.timestamp, CustomError_874bbe17());
                require(msg.data[0x04 + arg0 + 0x40] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x40]] <= 0xffffffffffffffff);
                require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x40]) <= msg.data.length - (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x40]] << 0x06));
                if (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x40]] <= 0xffffffffffffffff) {
                    uint256 var_d = var_d + (0x20 + 0x20 * msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x40]]);
                    if (0 >= msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x40]]) {
                        require(msg.data[0x04 + arg0 + 0x60] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]] <= 0xffffffffffffffff);
                        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]) <= msg.data.length - (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]] << 0x06));
                        if (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]] <= 0xffffffffffffffff) {
                            uint256 var_d = var_d + (0x20 + 0x20 * msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]]);
                            if (0 >= msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]]) {
                                uint256 var_d = 0x20 + var_d;
                                require(0x04 + arg0 + 0x20 - (0x04 + arg0) >= 0x20);
                                require(msg.data[0x04 + arg0] == address(msg.data[0x04 + arg0]));
                                require(0x04 + arg0 + 0x40 - (0x04 + arg0 + 0x20) >= 0x20);
                                require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
                                uint256 var_d = 0x40 + var_d;
                                uint256 var_d = var_d + 0xc0;
                                uint256 var_d = var_d + 0x20;
                                require(memory[0x20]);
                                if (0 <= 0x03 && 0 <= 0x03) {
                                    if (0 <= 0x03) {
                                        if (0 <= 0x03) {
                                            require(address(this) == address(var_am), "Invalid signature");
                                            if (arg2 <= 0x01) {
                                                require(arg2, "Volume invalid");
                                                require(arg2 > 0x01, CustomError_8f02d8a4());
                                            }
                                            revert CustomError_d78bce0c();
                                        }
                                        revert CustomError_fce698f7();
                                    }
                                    revert CustomError_f645eedf();
                                }
                            } else {
                                if (0 < msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x60]]) {
                                    uint256 var_d = 0x80 + var_d;
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xd5add906
    /// @custom:signature   Unresolved_d5add906(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_d5add906(address arg0, uint256 arg1) public {
        require(true);
        require(0x6b6020b829a4aacc4a82e3a4cd84c8ee570fec39 == address(this), CustomError_5b8a9fbc());
        require(0x6b6020b829a4aacc4a82e3a4cd84c8ee570fec39 == msg.sender, CustomError_2a19e833());
        require(arg0, CustomError_e6c4247b());
        if (arg1 == storage_map_m[arg0].field_0) {
            emit SolverUpdated(arg0, arg1);
        } else {
            storage_map_m[arg0] = arg1 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_m[arg0];
            if (!arg1) {
                if (solverCount) {
                    solverCount += type(uint256).max;
                    emit SolverUpdated(arg0, arg1);
                }
            } else {
                if (solverCount + 0x01) {
                    solverCount += 0x01;
                    emit SolverUpdated(arg0, arg1);
                }
            }
        }
    }
    
    /// @custom:selector    0xd9caed12
    /// @custom:signature   Unresolved_d9caed12(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d9caed12(address arg0) public pure {
        require(true);
    }
}