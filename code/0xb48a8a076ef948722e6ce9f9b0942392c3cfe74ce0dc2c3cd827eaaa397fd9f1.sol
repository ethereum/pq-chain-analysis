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
    bytes public constant getECLPParams = 0000000000000000000000000000000000000000000000000de0893a1f26e0000000000000000000000000000000000000000000000000000de0e42d2fa1200000000000000000000000000000000000000000000000000009d025defee4df4400000000000000000000000000000000000000000000000009d025defee4df440000000000000000000000000000000000000000000000a2a15d09519be00000fffffffffffffffffffffffffffffffffa5f8feb274e465f634f3dec5889da1f000000000000000000000000000000004b055b80711ecaf8521d29f62d3e90160000000000000000000000000000000005a05dbf5690723512d91133c4f6b962000000000000000000000000000000004b055ce0747ae7326dbe6dfcc593c3a10000000000000000000000000000000005a066ea17a115ead7c4e9a3b6366fa1000000000000000000000000000000004b055c3072ccd9155fedcbf9796929db00000000000000000000000000000000000000b001ae0e1d0dd0a2034c2a99c6fffffffffffffffffffffffffffffffffffff6d53eef5c4a3b1427900ec049c0000000000000000000000000000000004b3b4ca85a86c473e421ffd60063dc80;
    bytes public constant getNormalizedWeights = 0xBytes([0, 0]);
    uint256 public constant getPoolId = 76631825135028964534029835183754534638370392136530786103216193410948201973705;
    uint256 public constant getVault = 1062276670219503018717391839032010498165418226376;
    uint256 public constant rateProvider0 = 258577468823245419569998484661029917255151905775;
    uint256 public constant rateProvider1 = 0;
    uint256 public constant unresolved_893d20e8 = 1247720114013324287715018185849963096593555252572;
    
    bytes32 store_c; // storage slot: 0x02
    string public unresolved_06fdde03; // storage slot: 0x03
    string public unresolved_95d89b41; // storage slot: 0x04
    uint8 store_i; // storage slot: 0x05
    bytes32 store_j; // storage slot: 0x07
    uint8 store_e; // storage slot: 0x07
    uint64 public getSwapFeePercentage; // storage slot: 0x08
    bytes32 store_d; // storage slot: 0x09
    address public pauseManager; // storage slot: 0x0a
    bytes32 store_b; // storage slot: 0x0a
    
    mapping(address => bytes32) storage_map_k; // storage slot: 0x00
    mapping(address => mapping(address => uint256)) storage_map_h; // storage slot: 0x01
    mapping(address => bytes32) storage_map_l; // storage slot: 0x06
    
    event Event_8c5be1e5();
    event PauseManagerChanged(address, address);
    event PausedLocally();
    event PausedStateChanged(bool);
    event UnpausedLocally();
    
    /// @custom:selector    0x8002df18
    /// @custom:signature   changePauseManager(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function changePauseManager(address arg0) public payable {
        require(true);
        if (pauseManager == msg.sender) {
            store_b = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_b;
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
        return store_c;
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
    
    /// @custom:selector    0xc0ff1a15
    /// @custom:signature   getInvariant() public payable
    function getInvariant() public payable {
        if (!0x01) {
            if (!0) {
                if (address(0xba12222222228d8ba445958a75a0704d566bf2c8).code.length) {
                    (bool success, bytes memory ret0) = address(0xba12222222228d8ba445958a75a0704d566bf2c8).Unresolved_b05f8e48(0xa96c13734ae2d57c30307027f17ccbca67a3eac30002000000000000000007c9); // staticcall
                }
                revert();
            } else {
                require(address(0).code.length);
                (bool success, bytes memory ret0) = address(0).getRate(); // staticcall
                require(success);
                uint256 var_b = var_b + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(var_b + ret0.length - var_b >= 0x20);
                if (!0x0c9f2c9cd04674edea40000000) {
                    require(!0x0c9f2c9cd04674edea40000000, "BAL#003");
                    require(address(0xba12222222228d8ba445958a75a0704d566bf2c8).code.length);
                    (bool success, bytes memory ret0) = address(0xba12222222228d8ba445958a75a0704d566bf2c8).Unresolved_b05f8e48(0xa96c13734ae2d57c30307027f17ccbca67a3eac30002000000000000000007c9); // staticcall
                    require(success);
                    uint256 var_b = var_b + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    require(var_b + ret0.length - var_b >= 0x80);
                    require(var_i == address(var_i));
                }
            }
        }
    }
    
    /// @custom:selector    0x623a2e75
    /// @custom:signature   getInvariantDivActualSupply() public payable
    function getInvariantDivActualSupply() public payable {
        if (!0x01) {
            if (!0) {
                if (address(0xba12222222228d8ba445958a75a0704d566bf2c8).code.length) {
                    (bool success, bytes memory ret0) = address(0xba12222222228d8ba445958a75a0704d566bf2c8).Unresolved_b05f8e48(0xa96c13734ae2d57c30307027f17ccbca67a3eac30002000000000000000007c9); // staticcall
                }
                revert();
            } else {
                require(address(0).code.length);
                (bool success, bytes memory ret0) = address(0).getRate(); // staticcall
                require(success);
                uint256 var_b = var_b + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(var_b + ret0.length - var_b >= 0x20);
                if (!0x0c9f2c9cd04674edea40000000) {
                    require(!0x0c9f2c9cd04674edea40000000, "BAL#003");
                    require(address(0xba12222222228d8ba445958a75a0704d566bf2c8).code.length);
                    (bool success, bytes memory ret0) = address(0xba12222222228d8ba445958a75a0704d566bf2c8).Unresolved_b05f8e48(0xa96c13734ae2d57c30307027f17ccbca67a3eac30002000000000000000007c9); // staticcall
                    require(success);
                    uint256 var_b = var_b + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    require(var_b + ret0.length - var_b >= 0x80);
                    require(var_i == address(var_i));
                }
            }
        }
    }
    
    /// @custom:selector    0x9b02cdde
    /// @custom:signature   getLastInvariant() public view returns (uint256)
    function getLastInvariant() public view returns (uint256) {
        return store_d;
    }
    
    /// @custom:selector    0x4a6b0b15
    /// @custom:signature   getMiscData() public view
    function getMiscData() public view {
    }
    
    /// @custom:selector    0x1c0de051
    /// @custom:signature   getPausedState() public view returns (bool)
    function getPausedState() public view returns (bool) {
        if (block.timestamp > 0x6ab18be7) {
            return abi.encodePacked(block.timestamp <= 0x6ab18be7, 0x6ab18be7, 0x6ab18be7);
        } else {
            return abi.encodePacked(store_e, 0x6ab18be7, 0x6ab18be7);
        }
    }
    
    /// @custom:selector    0x679aefce
    /// @custom:signature   getRate() public payable
    function getRate() public payable {
        if (!0x01) {
            if (!0) {
                if (address(0xba12222222228d8ba445958a75a0704d566bf2c8).code.length) {
                    (bool success, bytes memory ret0) = address(0xba12222222228d8ba445958a75a0704d566bf2c8).Unresolved_b05f8e48(0xa96c13734ae2d57c30307027f17ccbca67a3eac30002000000000000000007c9); // staticcall
                }
                revert();
            } else {
                require(address(0).code.length);
                (bool success, bytes memory ret0) = address(0).getRate(); // staticcall
                require(success);
                uint256 var_b = var_b + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(var_b + ret0.length - var_b >= 0x20);
                if (!0x0c9f2c9cd04674edea40000000) {
                    require(!0x0c9f2c9cd04674edea40000000, "BAL#003");
                    require(address(0xba12222222228d8ba445958a75a0704d566bf2c8).code.length);
                    (bool success, bytes memory ret0) = address(0xba12222222228d8ba445958a75a0704d566bf2c8).Unresolved_b05f8e48(0xa96c13734ae2d57c30307027f17ccbca67a3eac30002000000000000000007c9); // staticcall
                    require(success);
                    uint256 var_b = var_b + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    require(var_b + ret0.length - var_b >= 0x80);
                    require(var_i == address(var_i));
                }
            }
        }
    }
    
    /// @custom:selector    0x702ec091
    /// @custom:signature   getTokenRates() public payable returns (bytes memory)
    function getTokenRates() public payable returns (bytes memory) {
        if (address(0x2d4b03c4a10e86bf1489b5741c5aa8b7efafebef).code.length) {
            (bool success, bytes memory ret0) = address(0x2d4b03c4a10e86bf1489b5741c5aa8b7efafebef).getRate(); // staticcall
        }
        revert();
        return abi.encodePacked(0x0de0b6b3a7640000, 0x0de0b6b3a7640000);
    }
    
    /// @custom:selector    0x38e9922e
    /// @custom:signature   setSwapFeePercentage(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setSwapFeePercentage(uint256 arg0) public payable {
        if (0xda8db4779333b8eb64328355bc7ad6f2d583e55c == 0xba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1b) {
            require(0xda8db4779333b8eb64328355bc7ad6f2d583e55c == 0xba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1b, "BAL#401");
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
        storage_map_h[msg.sender][arg0] = arg1;
        emit Event_8c5be1e5(msg.sender, arg0, arg1);
        return true;
    }
    
    /// @custom:selector    0x18160ddd
    /// @custom:signature   Unresolved_18160ddd() public view returns (uint256)
    function Unresolved_18160ddd() public view returns (uint256) {
        return store_c;
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_23b872dd(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x313ce567
    /// @custom:signature   Unresolved_313ce567() public view returns (bool)
    function Unresolved_313ce567() public view returns (bool) {
        return store_i;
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
        require(arg1 + storage_map_h[msg.sender][arg0] >= storage_map_h[msg.sender][arg0], "BAL#000");
        storage_map_h[msg.sender][arg0] += arg1;
        emit Event_8c5be1e5(msg.sender, arg0, arg1 + storage_map_h[msg.sender][arg0]);
        return true;
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   Unresolved_3f4ba83a() public payable
    function Unresolved_3f4ba83a() public payable {
        uint256 var_a = 0x40 + var_a;
        if (msg.sender == pauseManager) {
            if (!0) {
                require(block.timestamp < 0x6ab18be7, "BAL#425");
            } else {
                require(block.timestamp < 0x6ab18be7, "BAL#403");
            }
            store_j = store_j & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
            emit PausedStateChanged(0);
            emit UnpausedLocally();
        } else {
            require(0 < var_k, "\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0");
        }
    }
    
    /// @custom:selector    0x6028bfd4
    /// @custom:signature   Unresolved_6028bfd4(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_6028bfd4(uint256 arg0, address arg1) public pure {
        require(true);
    }
    
    /// @custom:selector    0x70a08231
    /// @custom:signature   Unresolved_70a08231(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_70a08231(address arg0) public view returns (uint256) {
        require(true);
        return storage_map_k[arg0];
    }
    
    /// @custom:selector    0x74f3b009
    /// @custom:signature   Unresolved_74f3b009(uint256 arg0, address arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_74f3b009(uint256 arg0, address arg1) public pure {
        require(true);
    }
    
    /// @custom:selector    0x7ecebe00
    /// @custom:signature   Unresolved_7ecebe00(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_7ecebe00(address arg0) public view returns (uint256) {
        require(true);
        return storage_map_l[arg0];
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   Unresolved_8456cb59() public payable
    function Unresolved_8456cb59() public payable {
        if (msg.sender == pauseManager) {
            if (!0x01) {
                require(block.timestamp < 0x6ab18be7, "BAL#425");
            } else {
                require(block.timestamp < 0x6ab18be7, "BAL#403");
            }
            store_j = 0x01 | store_j & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00;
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
        if (!0x01) {
            if (!0) {
                if (address(0xba12222222228d8ba445958a75a0704d566bf2c8).code.length) {
                    (bool success, bytes memory ret0) = address(0xba12222222228d8ba445958a75a0704d566bf2c8).Unresolved_b05f8e48(0xa96c13734ae2d57c30307027f17ccbca67a3eac30002000000000000000007c9); // staticcall
                }
                revert();
            } else {
                require(address(0).code.length);
                (bool success, bytes memory ret0) = address(0).getRate(); // staticcall
                require(success);
                uint256 var_b = var_b + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                require(var_b + ret0.length - var_b >= 0x20);
                if (!0x0c9f2c9cd04674edea40000000) {
                    require(!0x0c9f2c9cd04674edea40000000, "BAL#003");
                    require(address(0xba12222222228d8ba445958a75a0704d566bf2c8).code.length);
                    (bool success, bytes memory ret0) = address(0xba12222222228d8ba445958a75a0704d566bf2c8).Unresolved_b05f8e48(0xa96c13734ae2d57c30307027f17ccbca67a3eac30002000000000000000007c9); // staticcall
                    require(success);
                    uint256 var_b = var_b + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                    require(var_b + ret0.length - var_b >= 0x80);
                    require(var_i == address(var_i));
                }
            }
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
            if (arg1 < storage_map_h[msg.sender][arg0]) {
                storage_map_h[msg.sender][arg0] -= arg1;
                emit Event_8c5be1e5(msg.sender, arg0, storage_map_h[msg.sender][arg0] - arg1);
            } else {
                storage_map_h[msg.sender][arg0] = 0;
                emit Event_8c5be1e5(msg.sender, arg0, 0);
            }
        } else {
            if (arg1 < type(uint256).max) {
                storage_map_h[msg.sender][arg0] = type(uint256).max - arg1;
                emit Event_8c5be1e5(msg.sender, arg0, type(uint256).max - arg1);
            } else {
                storage_map_h[msg.sender][arg0] = 0;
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
        if (uint8(store_b / 0x01000000000000000000000000000000000000000000)) {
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
        return uint8(store_b / 0x010000000000000000000000000000000000000000);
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
        if (msg.data.length - 0x04 >= 0x20) {
            if (0xda8db4779333b8eb64328355bc7ad6f2d583e55c == 0xba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1b) {
                if (0xda8db4779333b8eb64328355bc7ad6f2d583e55c == 0xba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1ba1b) {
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
                    require(msg.sender == 0xda8db4779333b8eb64328355bc7ad6f2d583e55c, "BAL#401");
                }
                store_b = store_b & 0xffffffffffffffffffffff00ffffffffffffffffffffffffffffffffffffffff | 0x010000000000000000000000000000000000000000 * arg0;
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
}