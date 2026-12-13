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
    bytes public constant unresolved_ad3cb1cc = 0xBytes([53, 46, 48, 46, 48]);
    
    address public executorRegistry; // storage slot: 0x00
    bytes32 store_d; // storage slot: 0x00
    address public unresolved_238ac933; // storage slot: 0x01
    bytes32 store_j; // storage slot: 0x01
    address store_c; // storage slot: var_a
    bytes32 store_h; // storage slot: var_a
    uint64 store_g; // storage slot: var_a
    uint8 store_i; // storage slot: var_a
    
    mapping(uint256 => uint8) storage_map_e; // storage slot: 0x02
    mapping(uint256 => uint8) storage_map_a; // storage slot: 0x03
    
    error CustomError_00000000();
    event Event_8be0079c();
    event Event_bc7cd75a();
    event Event_c7f505b2();
    event ExecutorRegistryAdded();
    event SignerSet(address);
    
    /// @custom:selector    0x26a6ea15
    /// @custom:signature   actionExecuted(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function actionExecuted(bytes32 arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        var_c = storage_map_a[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0xd8e4c8d1
    /// @custom:signature   setExecutorRegistry(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setExecutorRegistry(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - store_c), CustomError_118cdaa7());
        require(arg0, CustomError_d92e233d());
        store_d = store_d & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg0;
        emit ExecutorRegistryAdded();
    }
    
    /// @custom:selector    0xfb69bd19
    /// @custom:signature   taskExecuted(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function taskExecuted(uint256 arg0) public view returns (bool) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        var_c = storage_map_e[arg0].field_0;
        return var_c;
    }
    
    /// @custom:selector    0x485cc955
    /// @custom:signature   Unresolved_485cc955(address arg0, address arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_485cc955(address arg0, address arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(!(arg1 - arg1));
        require(store_g, CustomError_f92ee8a9());
        require(!address(this).code.length, CustomError_f92ee8a9());
        store_h = 0x01 | store_h & 0xffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000;
        if (!store_i) {
            store_h = 0x010000000000000001 | 0xffffffffffffffffffffffffffffffffffffffffffffff000000000000000000 & store_h;
            revert CustomError_d7e6bcf8();
        } else {
            require(store_i, CustomError_d7e6bcf8());
            require(store_i, CustomError_d7e6bcf8());
            require(arg0, CustomError_1e4fbdf7());
            store_h = arg0 | store_h & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
            emit Event_8be0079c(store_c, arg0);
            store_d = store_d & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | arg1;
            if (!store_i) {
                store_h = store_h & 0xffffffffffffffffffffffffffffffffffffffffffffff00ffffffffffffffff;
                emit Event_c7f505b2(0x01);
            }
        }
    }
    
    /// @custom:selector    0x4f1ef286
    /// @custom:signature   Unresolved_4f1ef286(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4f1ef286(address arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x40);
        require(!(arg0 - arg0));
        require(arg1 <= 0xffffffffffffffff);
        require(arg1 + 0x23 < msg.data.length);
        if (msg.data[0x04 + arg1] <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + msg.data[0x04 + arg1]) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
            uint256 var_c = var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + var_d) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            uint256 var_d = msg.data[0x04 + arg1];
            require(arg1 + 0x24 + msg.data[0x04 + arg1] <= msg.data.length);
            require(0x64f6d0574633921fb00577ae332e2610f6ae320b == address(this), CustomError_e07c8dba());
            require(0x64f6d0574633921fb00577ae332e2610f6ae320b != address(this), CustomError_e07c8dba());
            require(!(msg.sender - store_c), CustomError_118cdaa7());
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
                store_h = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_h;
                emit Event_bc7cd75a(arg0);
                if (var_g) {
                    (bool success, bytes memory ret0) = address(arg0).Unresolved_(memory[var_c + 0x20:var_c + 0x20 + var_g]); // delegatecall
                    if (!ret0.length) {
                        if (success) {
                            if (!var_h) {
                                require(arg0.code.length, CustomError_9996b315());
                            } else {
                                require(var_h, CustomError_9996b315());
                            }
                        } else {
                            require(var_h, CustomError_d6bda275());
                        }
                    } else {
                        if (ret0.length <= 0xffffffffffffffff && !(var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_c + (0x20 + (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0 & 0x1f + ret0.length) + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_c)) {
                            if (success) {
                                require(arg0.code.length, CustomError_9996b315());
                            } else {
                                require(var_g, CustomError_d6bda275());
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x6c19e783
    /// @custom:signature   Unresolved_6c19e783(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_6c19e783(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - store_c), CustomError_118cdaa7());
        require(arg0, CustomError_d92e233d());
        store_j = store_j & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 | var_c;
        emit SignerSet(arg0);
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public payable
    function Unresolved_715018a6() public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        require(!(msg.sender - store_c), CustomError_118cdaa7());
        store_h = store_h & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(store_c, 0);
    }
    
    /// @custom:selector    0x8da5cb5b
    /// @custom:signature   Unresolved_8da5cb5b() public view returns (address)
    function Unresolved_8da5cb5b() public view returns (address) {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0);
        return store_c;
    }
    
    /// @custom:selector    0xa8d585c0
    /// @custom:signature   Unresolved_a8d585c0(uint256 arg0, address arg1, uint256 arg2, address arg3, uint256 arg4) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_a8d585c0(uint256 arg0, address arg1, uint256 arg2, address arg3, uint256 arg4) public pure {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0xa0);
        require(!(arg1 - arg1));
        require(arg2 <= 0xffffffffffffffff);
        require(arg2 + 0x23 < msg.data.length);
        require(msg.data[0x04 + arg2] <= 0xffffffffffffffff);
        require(arg2 + msg.data[0x04 + arg2] + 0x24 <= msg.data.length);
        require(!(arg3 - arg3));
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(!(arg0 - arg0));
        require(!(msg.sender - store_c), CustomError_118cdaa7());
        require(arg0, CustomError_1e4fbdf7());
        store_h = arg0 | store_h & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(store_c, arg0);
    }
    
    /// @custom:selector    0xf88ffe53
    /// @custom:signature   Unresolved_f88ffe53(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_f88ffe53(uint256 arg0, uint256 arg1) public payable {
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length - arg0 + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc >= 0x60);
        (bool success, bytes memory ret0) = address(executorRegistry).Unresolved_debfda30(msg.sender); // staticcall
        require(success);
        if (success) {
            if (!(var_c + 0x20 > 0xffffffffffffffff | var_c + 0x20 < var_c)) {
                uint256 var_c = var_c + 0x20;
                require(var_c + 0x20 - var_c >= 0x20);
                require(var_f - var_f, CustomError_341f61ec());
            }
        } else {
            require(0, CustomError_341f61ec());
            require(msg.data[arg0 + 0x24] < msg.data.length - (0x04 + arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffee1);
            require(msg.data[arg0 + 0x24] < msg.data.length - (0x04 + arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffee1);
            require(msg.data[0x04 + arg0 + msg.data[arg0 + 0x24] + 0x20] < msg.data.length - (0x04 + arg0 + msg.data[arg0 + 0x24]) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
            require(msg.data[0x04 + arg0 + msg.data[arg0 + 0x24] + msg.data[0x04 + arg0 + msg.data[arg0 + 0x24] + 0x20]] <= 0xffffffffffffffff);
            require(0x20 + (0x04 + arg0 + msg.data[arg0 + 0x24] + msg.data[0x04 + arg0 + msg.data[arg0 + 0x24] + 0x20]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[arg0 + 0x24] + msg.data[0x04 + arg0 + msg.data[arg0 + 0x24] + 0x20]]);
            require(msg.data[arg0 + 0x24] >= msg.data.length - (0x04 + arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffee1);
        }
    }
}