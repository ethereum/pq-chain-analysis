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
    bytes public constant getNormalizedWeights = 0xBytes([0, 0]);
    uint256 public constant getPoolId = 59452903581316004877239463784732334269932787985757915042837555136722674649043;
    bytes public constant getTokenRates = 0000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000de0b6b3a7640000;
    uint256 public constant getVault = 1062276670219503018717391839032010498165418226376;
    uint256 public constant rateProvider0 = 0;
    uint256 public constant rateProvider1 = 0;
    uint256 public constant unresolved_893d20e8 = 299066654950452884860354934814717391244625388541;
    
    address public unresolved_8da5cb5b; // storage slot: 0x00
    bytes32 store_u; // storage slot: 0x00
    bytes32 store_g; // storage slot: 0x03
    string public unresolved_06fdde03; // storage slot: 0x04
    string public unresolved_95d89b41; // storage slot: 0x05
    uint8 store_s; // storage slot: 0x06
    bytes32 store_p; // storage slot: 0x08
    uint8 store_k; // storage slot: 0x08
    uint64 public getSwapFeePercentage; // storage slot: 0x09
    bytes32 store_j; // storage slot: 0x0a
    bytes32 store_d; // storage slot: 0x0b
    uint120 store_v; // storage slot: 0x0b
    uint8 store_c; // storage slot: 0x0b
    address public capManager; // storage slot: 0x0c
    bytes32 store_m; // storage slot: 0x0c
    address public pauseManager; // storage slot: 0x0d
    bytes store_f; // storage slot: 0x0d
    address public balancerV2Vault; // storage slot: 0x0e
    bytes store_h; // storage slot: 0x0f
    bytes32 store_r; // storage slot: 0x10
    uint8 store_y; // storage slot: 0x10
    bytes store_i; // storage slot: 0x11
    
    mapping(address => bytes32) storage_map_t; // storage slot: 0x01
    mapping(address => mapping(address => uint256)) storage_map_o; // storage slot: 0x02
    mapping(address => bytes32) storage_map_w; // storage slot: 0x07
    
    error CustomError_00000000();
    event CapManagerUpdated(address);
    event CapParamsUpdated((bool,uint120,uint128));
    event Event_8be0079c();
    event Event_8c5be1e5();
    event PauseManagerChanged(address, address);
    event PausedLocally();
    event PausedStateChanged(bool);
    event UnpausedLocally();
    
    /// @custom:selector    0x3aeae0d3
    /// @custom:signature   capParams() public view returns (bool)
    function capParams() public view returns (bool) {
        return abi.encodePacked(var_i, uint120(var_k), uint128(var_m));
    }
    
    /// @custom:selector    0x8002df18
    /// @custom:signature   changePauseManager(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function changePauseManager(address arg0) public payable {
        require(true);
        if (pauseManager == msg.sender) {
            store_f = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_f;
            emit PauseManagerChanged(pauseManager, arg0);
        } else {
            require(var_h, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
        }
    }
    
    /// @custom:selector    0x851c1bb3
    /// @custom:signature   getActionId(bytes4 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function getActionId(bytes4 arg0) public pure returns (uint256) {
        require(arg0 == (arg0 & 0xffffffff00000000000000000000000000000000000000000000000000000000));
        uint256 var_d = var_d + 0x44;
        return keccak256(memory[0x20 + var_d:0x20 + var_d + var_f]);
    }
    
    /// @custom:selector    0x876f303b
    /// @custom:signature   getActualSupply() public view returns (uint256)
    function getActualSupply() public view returns (uint256) {
        return store_g;
    }
    
    /// @custom:selector    0xaaabadc5
    /// @custom:signature   getAuthorizer() public payable returns (address)
    function getAuthorizer() public payable returns (address) {
        require(address(0xba12222222228d8ba445958a75a0704d566bf2c8).code.length);
        (bool success, bytes memory ret0) = address(0xba12222222228d8ba445958a75a0704d566bf2c8).getAuthorizer(); // staticcall
        require(success);
        uint256 var_b = var_b + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
        require(var_b + ret0.length - var_b >= 0x20);
        require(var_c == address(var_c));
        return address(var_c);
    }
    
    /// @custom:selector    0x7be219a2
    /// @custom:signature   getECLPParams() public payable returns (bytes memory)
    function getECLPParams() public payable returns (bytes memory) {
        uint256 var_a = 0x40 + var_a;
        uint256 var_a = 0x40 + var_a;
        if (uint8(store_f / 0x010000000000000000000000000000000000000000)) {
            if (!uint8(store_f / 0x010000000000000000000000000000000000000000)) {
                require(address(0xe778c4a14520ffd22c85254a0bbbd921c1a910ed).code.length);
                (bool success, bytes memory ret0) = address(0xe778c4a14520ffd22c85254a0bbbd921c1a910ed).getRate(); // staticcall
                require(success);
                uint256 var_a = var_a + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(var_a + ret0.length - var_a >= 0x20);
                require(var_s < 0x0d529ae9e8600000, "GYR#369");
                require(var_s >= 0x0d529ae9e8600000, "GYR#369");
                require(address(0xba12222222228d8ba445958a75a0704d566bf2c8).code.length);
                (bool success, bytes memory ret0) = address(0xba12222222228d8ba445958a75a0704d566bf2c8).Unresolved_f94d4668(store_h); // staticcall
                require(success);
                uint256 var_a = var_a + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & ret0.length + 0x1f);
                require(var_a + ret0.length - var_a >= 0x60);
                require(var_s <= 0xffffffffffffffff);
                require(var_a + var_s + 0x1f < var_a + ret0.length);
                if (var_v <= 0xffffffffffffffff && !(var_a + (0x20 * var_v + 0x20) < var_a | var_a + (0x20 * var_v + 0x20) > 0xffffffffffffffff)) {
                    uint256 var_a = var_a + (0x20 * var_v + 0x20);
                    require(var_a + ret0.length >= 0x20 + (var_a + var_s + var_v * 0x20));
                    if (0 >= var_v) {
                        require(var_x <= 0xffffffffffffffff);
                        require(var_a + var_x + 0x1f < var_a + ret0.length);
                        if (var_y <= 0xffffffffffffffff && !(var_a + (0x20 * var_y + 0x20) < var_a | var_a + (0x20 * var_y + 0x20) > 0xffffffffffffffff)) {
                            uint256 var_a = var_a + (0x20 * var_y + 0x20);
                            require(var_a + ret0.length >= 0x20 + (var_a + var_x + var_y * 0x20));
                            if (0x01 < var_s && (var_aa && (0 < var_s && var_ab)) && var_ab) {
                                uint256 var_a = 0x40 + var_a;
                                uint256 var_a = 0x40 + var_a;
                            }
                        }
                    } else {
                        require(var_as == address(var_as));
                    }
                }
            } else {
                uint256 var_a = 0x40 + var_a;
                uint256 var_a = 0x40 + var_a;
                return abi.encodePacked(var_s, var_x, var_bm, var_bo, var_bq, var_bs, var_bu, var_bw, var_by, var_bm, var_bo, var_bq, var_cd, var_cf);
            }
        } else {
            uint256 var_a = 0x40 + var_a;
            uint256 var_a = 0x40 + var_a;
            return abi.encodePacked(var_s, var_x, var_bm, var_bo, var_bq, var_bs, var_bu, var_bw, var_by, var_bm, var_bo, var_bq, var_cd, var_cf);
        }
    }
    
    /// @custom:selector    0xc0ff1a15
    /// @custom:signature   getInvariant() public payable
    function getInvariant() public payable {
        uint256 var_c = msg.data[msg.data.length:msg.data.length + 0x40];
        if (!0x01) {
            require(address(0xba12222222228d8ba445958a75a0704d566bf2c8).code.length);
            (bool success, bytes memory ret0) = address(0xba12222222228d8ba445958a75a0704d566bf2c8).Unresolved_b05f8e48(0x837126a46682f08002513ca77788c926e0b6cbd60002000000000000000007d3); // staticcall
            require(success);
            uint256 var_b = var_b + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(var_b + ret0.length - var_b >= 0x80);
            require(var_g == address(var_g));
            if (!(var_c + var_h)) {
                require(!(var_c + var_h), "BAL#003");
                if (0 < var_h) {
                    if (!0) {
                        if (address(0xba12222222228d8ba445958a75a0704d566bf2c8).code.length) {
                            (bool success, bytes memory ret0) = address(0xba12222222228d8ba445958a75a0704d566bf2c8).Unresolved_b05f8e48(0x837126a46682f08002513ca77788c926e0b6cbd60002000000000000000007d3); // staticcall
                        }
                        revert();
                    } else {
                        require(address(0xe778c4a14520ffd22c85254a0bbbd921c1a910ed).code.length);
                        (bool success, bytes memory ret0) = address(0xe778c4a14520ffd22c85254a0bbbd921c1a910ed).getRate(); // staticcall
                        require(success);
                        uint256 var_b = var_b + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        require(var_b + ret0.length - var_b >= 0x20);
                    }
                }
            }
        } else {
            if (address(0xe778c4a14520ffd22c85254a0bbbd921c1a910ed).code.length) {
                (bool success, bytes memory ret0) = address(0xe778c4a14520ffd22c85254a0bbbd921c1a910ed).getRate(); // staticcall
            }
            revert();
        }
    }
    
    /// @custom:selector    0x623a2e75
    /// @custom:signature   getInvariantDivActualSupply() public payable
    function getInvariantDivActualSupply() public payable {
        uint256 var_c = msg.data[msg.data.length:msg.data.length + 0x40];
        if (!0x01) {
            require(address(0xba12222222228d8ba445958a75a0704d566bf2c8).code.length);
            (bool success, bytes memory ret0) = address(0xba12222222228d8ba445958a75a0704d566bf2c8).Unresolved_b05f8e48(0x837126a46682f08002513ca77788c926e0b6cbd60002000000000000000007d3); // staticcall
            require(success);
            uint256 var_b = var_b + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(var_b + ret0.length - var_b >= 0x80);
            require(var_g == address(var_g));
            if (!(var_c + var_h)) {
                require(!(var_c + var_h), "BAL#003");
                if (0 < var_h) {
                    if (!0) {
                        if (address(0xba12222222228d8ba445958a75a0704d566bf2c8).code.length) {
                            (bool success, bytes memory ret0) = address(0xba12222222228d8ba445958a75a0704d566bf2c8).Unresolved_b05f8e48(0x837126a46682f08002513ca77788c926e0b6cbd60002000000000000000007d3); // staticcall
                        }
                        revert();
                    } else {
                        require(address(0xe778c4a14520ffd22c85254a0bbbd921c1a910ed).code.length);
                        (bool success, bytes memory ret0) = address(0xe778c4a14520ffd22c85254a0bbbd921c1a910ed).getRate(); // staticcall
                        require(success);
                        uint256 var_b = var_b + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        require(var_b + ret0.length - var_b >= 0x20);
                    }
                }
            }
        } else {
            if (address(0xe778c4a14520ffd22c85254a0bbbd921c1a910ed).code.length) {
                (bool success, bytes memory ret0) = address(0xe778c4a14520ffd22c85254a0bbbd921c1a910ed).getRate(); // staticcall
            }
            revert();
        }
    }
    
    /// @custom:selector    0x9b02cdde
    /// @custom:signature   getLastInvariant() public view returns (uint256)
    function getLastInvariant() public view returns (uint256) {
        return store_j;
    }
    
    /// @custom:selector    0x4a6b0b15
    /// @custom:signature   getMiscData() public view
    function getMiscData() public view {
    }
    
    /// @custom:selector    0x1c0de051
    /// @custom:signature   getPausedState() public view returns (bool)
    function getPausedState() public view returns (bool) {
        if (block.timestamp > 0x6ac886cf) {
            return abi.encodePacked(block.timestamp <= 0x6ac886cf, 0x6ac886cf, 0x6ac886cf);
        } else {
            return abi.encodePacked(store_k, 0x6ac886cf, 0x6ac886cf);
        }
    }
    
    /// @custom:selector    0x679aefce
    /// @custom:signature   getRate() public payable
    function getRate() public payable {
        uint256 var_c = msg.data[msg.data.length:msg.data.length + 0x40];
        if (!0x01) {
            require(address(0xba12222222228d8ba445958a75a0704d566bf2c8).code.length);
            (bool success, bytes memory ret0) = address(0xba12222222228d8ba445958a75a0704d566bf2c8).Unresolved_b05f8e48(0x837126a46682f08002513ca77788c926e0b6cbd60002000000000000000007d3); // staticcall
            require(success);
            uint256 var_b = var_b + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(var_b + ret0.length - var_b >= 0x80);
            require(var_g == address(var_g));
            if (!(var_c + var_h)) {
                require(!(var_c + var_h), "BAL#003");
                if (0 < var_h) {
                    if (!0) {
                        if (address(0xba12222222228d8ba445958a75a0704d566bf2c8).code.length) {
                            (bool success, bytes memory ret0) = address(0xba12222222228d8ba445958a75a0704d566bf2c8).Unresolved_b05f8e48(0x837126a46682f08002513ca77788c926e0b6cbd60002000000000000000007d3); // staticcall
                        }
                        revert();
                    } else {
                        require(address(0xe778c4a14520ffd22c85254a0bbbd921c1a910ed).code.length);
                        (bool success, bytes memory ret0) = address(0xe778c4a14520ffd22c85254a0bbbd921c1a910ed).getRate(); // staticcall
                        require(success);
                        uint256 var_b = var_b + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        require(var_b + ret0.length - var_b >= 0x20);
                    }
                }
            }
        } else {
            if (address(0xe778c4a14520ffd22c85254a0bbbd921c1a910ed).code.length) {
                (bool success, bytes memory ret0) = address(0xe778c4a14520ffd22c85254a0bbbd921c1a910ed).getRate(); // staticcall
            }
            revert();
        }
    }
    
    /// @custom:selector    0x8d934485
    /// @custom:signature   poolID() public view returns (uint256)
    function poolID() public view returns (uint256) {
        return store_h;
    }
    
    /// @custom:selector    0x0e608b30
    /// @custom:signature   setCapManager(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setCapManager(address arg0) public payable {
        require(true);
        if (msg.sender == capManager) {
            store_m = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_m;
            emit CapManagerUpdated(arg0);
        } else {
            if (0 >= var_g) {
                revert("\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
            } else {
                revert("not authorized");
            }
        }
    }
    
    /// @custom:selector    0x38e9922e
    /// @custom:signature   setSwapFeePercentage(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setSwapFeePercentage(uint256 arg0) public payable {
        if (0x34629cd488b03ce42854c19d8cfafed2ba9723fd == 0xba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1b) {
            require(0x34629cd488b03ce42854c19d8cfafed2ba9723fd == 0xba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1b, "BAL#401");
            require(address(0xba12222222228d8ba445958a75a0704d566bf2c8).code.length);
            (bool success, bytes memory ret0) = address(0xba12222222228d8ba445958a75a0704d566bf2c8).getAuthorizer(); // staticcall
            require(success);
            uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(var_d + ret0.length - var_d >= 0x20);
            require(var_f == address(var_f));
            var_h = keccak256(memory[0x20 + var_d:0x20 + var_d + var_f]);
            require(address(var_f).code.length);
            (bool success, bytes memory ret0) = address(address(var_f)).Unresolved_9be2a884(var_h); // staticcall
            require(success);
            require(ret0.length >= 0x20);
            require(var_f, "BAL#401");
        } else {
            uint256 var_d = var_d + 0x44;
            if (address(0xba12222222228d8ba445958a75a0704d566bf2c8).code.length) {
                (bool success, bytes memory ret0) = address(0xba12222222228d8ba445958a75a0704d566bf2c8).getAuthorizer(); // staticcall
            }
            revert();
        }
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   Unresolved_095ea7b3(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_095ea7b3(address arg0, uint256 arg1) public payable returns (bool) {
        require(true);
        storage_map_o[msg.sender][arg0] = arg1;
        emit Event_8c5be1e5(msg.sender, arg0, arg1);
        return true;
    }
    
    /// @custom:selector    0x16c38b3c
    /// @custom:signature   Unresolved_16c38b3c(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_16c38b3c(uint256 arg0) public payable {
        if (msg.data.length - 0x04 >= 0x20) {
            if (0x34629cd488b03ce42854c19d8cfafed2ba9723fd == 0xba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1b) {
                require(address(0xba12222222228d8ba445958a75a0704d566bf2c8).code.length);
                (bool success, bytes memory ret0) = address(0xba12222222228d8ba445958a75a0704d566bf2c8).getAuthorizer(); // staticcall
                require(success);
                uint256 var_d = var_d + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(var_d + ret0.length - var_d >= 0x20);
                require(var_f == address(var_f));
                var_h = keccak256(memory[0x20 + var_d:0x20 + var_d + var_f]);
                require(address(var_f).code.length);
                (bool success, bytes memory ret0) = address(address(var_f)).Unresolved_9be2a884(var_h); // staticcall
                require(success);
                require(ret0.length >= 0x20);
                require(var_f, "BAL#401");
                if (!arg0) {
                    require(block.timestamp < 0x6ac886cf, "BAL#425");
                } else {
                    require(block.timestamp < 0x6ac886cf, "BAL#403");
                }
                store_p = arg0 | store_p & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
                emit PausedStateChanged(arg0);
            } else {
                uint256 var_d = var_d + 0x44;
                if (address(0xba12222222228d8ba445958a75a0704d566bf2c8).code.length) {
                    (bool success, bytes memory ret0) = address(0xba12222222228d8ba445958a75a0704d566bf2c8).getAuthorizer(); // staticcall
                }
                revert();
            }
        }
        revert();
    }
    
    /// @custom:selector    0x18160ddd
    /// @custom:signature   Unresolved_18160ddd() public view returns (uint256)
    function Unresolved_18160ddd() public view returns (uint256) {
        return store_g;
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_23b872dd(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x3058df4f
    /// @custom:signature   Unresolved_3058df4f(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_3058df4f(uint256 arg0) public payable {
        require(unresolved_8da5cb5b == msg.sender, CustomError_118cdaa7());
        store_r = store_r & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff | 0x0100 * arg0;
    }
    
    /// @custom:selector    0x313ce567
    /// @custom:signature   Unresolved_313ce567() public view returns (bool)
    function Unresolved_313ce567() public view returns (bool) {
        return store_s;
    }
    
    /// @custom:selector    0x31f6fb4f
    /// @custom:signature   Unresolved_31f6fb4f() public view returns (bool)
    function Unresolved_31f6fb4f() public view returns (bool) {
        return uint8(store_r / 0x0100);
    }
    
    /// @custom:selector    0x3644e515
    /// @custom:signature   Unresolved_3644e515() public view returns (uint256)
    function Unresolved_3644e515() public view returns (uint256) {
        uint256 var_g = 0x20 + (0x20 + (0x20 + (0x20 + (0x20 + (0x20 + var_g)))));
        var_h = keccak256(memory[0x20 + var_g:0x20 + var_g + var_i]);
        return var_h;
    }
    
    /// @custom:selector    0x39509351
    /// @custom:signature   Unresolved_39509351(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_39509351(address arg0, uint256 arg1) public payable returns (bool) {
        require(true);
        require(arg1 + storage_map_o[msg.sender][arg0] >= storage_map_o[msg.sender][arg0], "BAL#000");
        storage_map_o[msg.sender][arg0] += arg1;
        emit Event_8c5be1e5(msg.sender, arg0, arg1 + storage_map_o[msg.sender][arg0]);
        return true;
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   Unresolved_3f4ba83a() public payable
    function Unresolved_3f4ba83a() public payable {
        uint256 var_a = 0x40 + var_a;
        if (msg.sender == store_f) {
            if (!0) {
                require(block.timestamp < 0x6ac886cf, "BAL#425");
            } else {
                require(block.timestamp < 0x6ac886cf, "BAL#403");
            }
            store_p = store_p & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
            emit PausedStateChanged(0);
            emit UnpausedLocally();
        } else {
            require(0 < var_k, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
        }
    }
    
    /// @custom:selector    0x53043490
    /// @custom:signature   Unresolved_53043490(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_53043490(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x6028bfd4
    /// @custom:signature   Unresolved_6028bfd4(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_6028bfd4(uint256 arg0, address arg1) public pure {
        require(true);
    }
    
    /// @custom:selector    0x6039d0b4
    /// @custom:signature   Unresolved_6039d0b4(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_6039d0b4(uint256 arg0) public payable {
        require(unresolved_8da5cb5b == msg.sender, CustomError_118cdaa7());
        store_i = arg0;
    }
    
    /// @custom:selector    0x70a08231
    /// @custom:signature   Unresolved_70a08231(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_70a08231(address arg0) public view returns (uint256) {
        require(true);
        return storage_map_t[arg0];
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public payable
    function Unresolved_715018a6() public payable {
        require(unresolved_8da5cb5b == msg.sender, CustomError_118cdaa7());
        store_u = store_u & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
    }
    
    /// @custom:selector    0x74f3b009
    /// @custom:signature   Unresolved_74f3b009(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_74f3b009(uint256 arg0, address arg1) public pure {
        require(true);
    }
    
    /// @custom:selector    0x76e54a46
    /// @custom:signature   Unresolved_76e54a46(uint256 arg0, address arg1, address arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint120", "bytes15", "int120"]
    /// @param              arg2 ["address", "uint128", "bytes16", "int128"]
    function Unresolved_76e54a46(uint256 arg0, address arg1, address arg2) public payable {
        if (!(var_a + 0x60 > 0xffffffffffffffff | var_a + 0x60 < var_a)) {
            require(arg1 == uint120(arg1));
            require(arg2 == uint128(arg2));
            if (msg.sender == capManager) {
                store_d = uint128(var_i) * 0x0100000000000000000000000000000000 | uint128(uint120(var_j) * 0x0100 | 0xffffffffffffffffffffffffffffffff000000000000000000000000000000ff & (var_k | store_d & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00));
                emit CapParamsUpdated(store_c, store_v, store_d >> 0x80);
            } else {
                if (0 >= var_k) {
                    revert("\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
                } else {
                    revert("not authorized");
                }
            }
            revert();
        }
    }
    
    /// @custom:selector    0x7ecebe00
    /// @custom:signature   Unresolved_7ecebe00(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_7ecebe00(address arg0) public view returns (uint256) {
        require(true);
        return storage_map_w[arg0];
    }
    
    /// @custom:selector    0x80478e46
    /// @custom:signature   Unresolved_80478e46(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_80478e46(uint256 arg0) public payable {
        require(unresolved_8da5cb5b == msg.sender, CustomError_118cdaa7());
        store_h = arg0;
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   Unresolved_8456cb59() public payable
    function Unresolved_8456cb59() public payable {
        if (msg.sender == store_f) {
            if (!0x01) {
                require(block.timestamp < 0x6ac886cf, "BAL#425");
            } else {
                require(block.timestamp < 0x6ac886cf, "BAL#403");
            }
            store_p = 0x01 | store_p & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
            emit PausedStateChanged(0x01);
            emit PausedLocally();
        } else {
            require(var_k, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
        }
    }
    
    /// @custom:selector    0x87ec6817
    /// @custom:signature   Unresolved_87ec6817(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_87ec6817(uint256 arg0, address arg1) public pure {
        require(true);
    }
    
    /// @custom:selector    0x98d5fdca
    /// @custom:signature   Unresolved_98d5fdca() public payable
    function Unresolved_98d5fdca() public payable {
        uint256 var_c = msg.data[msg.data.length:msg.data.length + 0x40];
        if (!0x01) {
            require(address(0xba12222222228d8ba445958a75a0704d566bf2c8).code.length);
            (bool success, bytes memory ret0) = address(0xba12222222228d8ba445958a75a0704d566bf2c8).Unresolved_b05f8e48(0x837126a46682f08002513ca77788c926e0b6cbd60002000000000000000007d3); // staticcall
            require(success);
            uint256 var_b = var_b + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(var_b + ret0.length - var_b >= 0x80);
            require(var_g == address(var_g));
            if (!(var_c + var_h)) {
                require(!(var_c + var_h), "BAL#003");
                if (0 < var_h) {
                    if (!0) {
                        if (address(0xba12222222228d8ba445958a75a0704d566bf2c8).code.length) {
                            (bool success, bytes memory ret0) = address(0xba12222222228d8ba445958a75a0704d566bf2c8).Unresolved_b05f8e48(0x837126a46682f08002513ca77788c926e0b6cbd60002000000000000000007d3); // staticcall
                        }
                        revert();
                    } else {
                        require(address(0xe778c4a14520ffd22c85254a0bbbd921c1a910ed).code.length);
                        (bool success, bytes memory ret0) = address(0xe778c4a14520ffd22c85254a0bbbd921c1a910ed).getRate(); // staticcall
                        require(success);
                        uint256 var_b = var_b + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                        require(var_b + ret0.length - var_b >= 0x20);
                    }
                }
            }
        } else {
            if (address(0xe778c4a14520ffd22c85254a0bbbd921c1a910ed).code.length) {
                (bool success, bytes memory ret0) = address(0xe778c4a14520ffd22c85254a0bbbd921c1a910ed).getRate(); // staticcall
            }
            revert();
        }
    }
    
    /// @custom:selector    0x9d2c110c
    /// @custom:signature   Unresolved_9d2c110c(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_9d2c110c(uint256 arg0, address arg1) public pure {
        require(arg0 <= 0xffffffffffffffff);
        if (!(var_a + 0x0120 < var_a | var_a + 0x0120 > 0xffffffffffffffff)) {
            require(msg.data[0x04 + arg0] < 0x02);
            require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
        }
    }
    
    /// @custom:selector    0xa457c2d7
    /// @custom:signature   Unresolved_a457c2d7(address arg0, uint256 arg1) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a457c2d7(address arg0, uint256 arg1) public payable returns (bool) {
        require(true);
        if (arg0 != 0xba12222222228d8ba445958a75a0704d566bf2c8) {
            if (arg1 < storage_map_o[msg.sender][arg0]) {
                storage_map_o[msg.sender][arg0] -= arg1;
                emit Event_8c5be1e5(msg.sender, arg0, storage_map_o[msg.sender][arg0] - arg1);
            } else {
                storage_map_o[msg.sender][arg0] = 0;
                emit Event_8c5be1e5(msg.sender, arg0, 0);
            }
        } else {
            if (arg1 < type(uint256).max) {
                storage_map_o[msg.sender][arg0] = type(uint256).max - arg1;
                emit Event_8c5be1e5(msg.sender, arg0, type(uint256).max - arg1);
            } else {
                storage_map_o[msg.sender][arg0] = 0;
                emit Event_8c5be1e5(msg.sender, arg0, 0);
            }
        }
        return true;
    }
    
    /// @custom:selector    0xa9059cbb
    /// @custom:signature   Unresolved_a9059cbb(address arg0, uint256 arg1) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_a9059cbb(address arg0, uint256 arg1) public view {
        require(false, "BAL#408");
    }
    
    /// @custom:selector    0xaaee5ab9
    /// @custom:signature   Unresolved_aaee5ab9() public view returns (uint256)
    function Unresolved_aaee5ab9() public view returns (uint256) {
        if (uint8(store_f / 0x010000000000000000000000000000000000000000)) {
            return 0x01;
        } else {
            return 0;
        }
    }
    
    /// @custom:selector    0xd505accf
    /// @custom:signature   Unresolved_d505accf(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d505accf(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xd5c096c4
    /// @custom:signature   Unresolved_d5c096c4(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d5c096c4(uint256 arg0, address arg1) public pure {
        require(true);
    }
    
    /// @custom:selector    0xdcbf6d50
    /// @custom:signature   Unresolved_dcbf6d50() public view returns (bool)
    function Unresolved_dcbf6d50() public view returns (bool) {
        return store_y;
    }
    
    /// @custom:selector    0xdd62ed3e
    /// @custom:signature   Unresolved_dd62ed3e(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_dd62ed3e(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0xf1b3f171
    /// @custom:signature   Unresolved_f1b3f171(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_f1b3f171(uint256 arg0) public payable {
        require(unresolved_8da5cb5b == msg.sender, CustomError_118cdaa7());
        store_r = arg0 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & store_r;
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public payable {
        require(true);
        require(unresolved_8da5cb5b == msg.sender, CustomError_118cdaa7());
        if (arg0) {
            store_u = arg0 | store_u & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
            emit Event_8be0079c(unresolved_8da5cb5b, arg0);
        } else {
            uint256 var_c = var_c + 0x44;
            revert CustomError_1e4fbdf7();
        }
    }
}