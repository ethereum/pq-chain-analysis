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
    address public unresolved_8da5cb5b; // storage slot: 0x00
    bytes32 store_h; // storage slot: 0x00
    address public unresolved_61acbdcb; // storage slot: 0x01
    bytes32 store_g; // storage slot: 0x01
    bytes store_a; // storage slot: 0x02
    bytes store_b; // storage slot: 0x04
    uint256 store_i; // storage slot: 0x9b779b17422d0df92223018b32b4d1fa46e071723d6817e2486d003becc55f00
    
    mapping(bytes32 => bytes32) storage_map_e; // storage slot: 0x03
    mapping(bytes32 => bytes32) storage_map_d; // storage slot: 0x05
    
    error CustomError_00000000();
    event Event_8be0079c();
    event Event_b0f5cdd7();
    
    /// @custom:selector    0x2b8b6880
    /// @custom:signature   listApprovedAddresses() public view returns (bytes memory)
    function listApprovedAddresses() public view returns (bytes memory) {
        return abi.encodePacked(0x20, var_f);
    }
    
    /// @custom:selector    0x039a93ca
    /// @custom:signature   listOperators() public view returns (bytes memory)
    function listOperators() public view returns (bytes memory) {
        return abi.encodePacked(0x20, var_f);
    }
    
    /// @custom:selector    0x19aca1e6
    /// @custom:signature   Unresolved_19aca1e6(address arg0, uint256 arg1) public pure returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_19aca1e6(address arg0, uint256 arg1) public pure returns (address) {
        require(true);
        if (arg1) {
            return arg0 | 0x010000000000000000000000000000000000000000;
        } else {
            return arg0;
        }
    }
    
    /// @custom:selector    0x1ed6144e
    /// @custom:signature   Unresolved_1ed6144e(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_1ed6144e(uint256 arg0, uint256 arg1) public {
        if (!msg.value && (arg0 <= 0xffffffffffffffff && (msg.data.length > 0x04 + arg0 + 0x1f && msg.data[0x04 + arg0] <= 0xffffffffffffffff))) {
            require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
            if (0 < msg.data[0x04 + arg0]) {
                if (!arg1) {
                    if (0 < msg.data[0x04 + arg0]) {
                        require(0x20 + (0x04 + arg0) + 0x20 - (0x20 + (0x04 + arg0)) >= 0x20);
                        require(msg.data[0x20 + (0x04 + arg0)] == address(msg.data[0x20 + (0x04 + arg0)]));
                        if (storage_map_d[address(msg.data[0x20 + (0x04 + arg0)])] - 0x01 <= storage_map_d[address(msg.data[0x20 + (0x04 + arg0)])] && (store_b - 0x01 <= store_b && (store_b - 0x01 < store_b && storage_map_d[address(msg.data[0x20 + (0x04 + arg0)])] - 0x01 < store_b))) {
                            store_b[storage_map_d[address(msg.data[0x20 + (0x04 + arg0)])] - 0x01] = store_b[store_b - 0x01];
                            storage_map_d[store_b[store_b - 0x01]] = storage_map_d[store_b[store_b - 0x01]];
                        }
                    }
                } else {
                    if (0 < msg.data[0x04 + arg0]) {
                        require(0x20 + (0x04 + arg0) + 0x20 - (0x20 + (0x04 + arg0)) >= 0x20);
                        require(msg.data[0x20 + (0x04 + arg0)] == address(msg.data[0x20 + (0x04 + arg0)]));
                        if (0 < msg.data[0x04 + arg0]) {
                            require(0x20 + (0x04 + arg0) + 0x20 - (0x20 + (0x04 + arg0)) >= 0x20);
                            require(msg.data[0x20 + (0x04 + arg0)] == address(msg.data[0x20 + (0x04 + arg0)]));
                        }
                    }
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0x536b88a6
    /// @custom:signature   Unresolved_536b88a6(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_536b88a6(uint256 arg0, uint256 arg1) public {
        if (!msg.value && (arg0 <= 0xffffffffffffffff && (msg.data.length > 0x04 + arg0 + 0x1f && msg.data[0x04 + arg0] <= 0xffffffffffffffff))) {
            require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
            if (0 < msg.data[0x04 + arg0]) {
                if (!arg1) {
                    if (0 < msg.data[0x04 + arg0]) {
                        require(0x20 + (0x04 + arg0) + 0x20 - (0x20 + (0x04 + arg0)) >= 0x20);
                        require(msg.data[0x20 + (0x04 + arg0)] == address(msg.data[0x20 + (0x04 + arg0)]));
                        if (storage_map_e[address(msg.data[0x20 + (0x04 + arg0)])] - 0x01 <= storage_map_e[address(msg.data[0x20 + (0x04 + arg0)])] && (store_a - 0x01 <= store_a && (store_a - 0x01 < store_a && storage_map_e[address(msg.data[0x20 + (0x04 + arg0)])] - 0x01 < store_a))) {
                            store_a[storage_map_e[address(msg.data[0x20 + (0x04 + arg0)])] - 0x01] = store_a[store_a - 0x01];
                            storage_map_e[store_a[store_a - 0x01]] = storage_map_e[store_a[store_a - 0x01]];
                        }
                    }
                } else {
                    if (0 < msg.data[0x04 + arg0]) {
                        require(0x20 + (0x04 + arg0) + 0x20 - (0x20 + (0x04 + arg0)) >= 0x20);
                        require(msg.data[0x20 + (0x04 + arg0)] == address(msg.data[0x20 + (0x04 + arg0)]));
                        if (0 < msg.data[0x04 + arg0]) {
                            require(0x20 + (0x04 + arg0) + 0x20 - (0x20 + (0x04 + arg0)) >= 0x20);
                            require(msg.data[0x20 + (0x04 + arg0)] == address(msg.data[0x20 + (0x04 + arg0)]));
                        }
                    }
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0x61bb41a7
    /// @custom:signature   Unresolved_61bb41a7(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_61bb41a7(address arg0) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        store_g = arg0 | 0xffffffffffffffffffffffff0000000000000000000000000000000000000000 & store_g;
        emit Event_b0f5cdd7(arg0);
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   Unresolved_715018a6() public
    function Unresolved_715018a6() public {
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        store_h = store_h & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, 0);
    }
    
    /// @custom:selector    0xbd384806
    /// @custom:signature   Unresolved_bd384806(uint256 arg0, uint256 arg1, address arg2, address arg3, address arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint128", "bytes16", "int128"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    function Unresolved_bd384806(uint256 arg0, uint256 arg1, address arg2, address arg3, address arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9) public payable {
        require(arg0 <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(0x02 - store_i, CustomError_3ee5aeb5());
        store_i = 0x02;
        require(storage_map_d[tx.origin], "!o");
        require(0x04 + arg0 + 0x40 - (0x04 + arg0 + 0x20) >= 0x20);
        require(msg.data[0x04 + arg0 + 0x20] == uint128(msg.data[0x04 + arg0 + 0x20]));
        require(uint128(msg.data[0x04 + arg0 + 0x20]) >= block.timestamp, "Signature expired");
        require(0x04 + arg0 + 0x20 - (0x04 + arg0) >= 0x20);
        require(msg.data[0x04 + arg0] == address(msg.data[0x04 + arg0]));
        require(0x04 + arg0 + 0x40 - (0x04 + arg0 + 0x20) >= 0x20);
        require(msg.data[0x04 + arg0 + 0x20] == uint128(msg.data[0x04 + arg0 + 0x20]));
        require(0x04 + arg0 + 0x60 - (0x04 + arg0 + 0x40) >= 0x20);
        require(msg.data[0x04 + arg0 + 0x40] == uint128(msg.data[0x04 + arg0 + 0x40]));
        require(0x04 + arg0 + 0x80 - (0x04 + arg0 + 0x60) >= 0x20);
        require(msg.data[0x04 + arg0 + 0x60] == address(msg.data[0x04 + arg0 + 0x60]));
        require(0x04 + arg0 + 0xa0 - (0x04 + arg0 + 0x80) >= 0x20);
        require(msg.data[0x04 + arg0 + 0x80] == address(msg.data[0x04 + arg0 + 0x80]));
        require(msg.data[0x04 + arg0 + 0xa0] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xa0]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xa0]) <= msg.data.length - (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xa0]] << 0x05));
        if (0 >= msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xa0]]) {
            uint256 var_f = 0x20 + var_f + 0x40;
            require(msg.data[0x04 + arg0 + 0xc0] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
            require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xc0]] <= 0xffffffffffffffff);
            require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xc0]) <= msg.data.length - (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xc0]] << 0x05));
            require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xc0]] <= 0x07ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
            uint256 var_f = 0x40 + ((msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xc0]] << 0x05) + (0x20 + var_f));
            require(msg.data[0x04 + arg0 + 0xe0] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
            require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]] <= 0xffffffffffffffff);
            require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]) <= msg.data.length - (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]] << 0x05));
            if (0 >= msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0]]) {
                uint256 var_f = 0x20 + var_f + 0x40;
                require(msg.data[0x04 + arg0 + 0x0100] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]] <= 0xffffffffffffffff);
                require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]) <= msg.data.length - (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]] << 0x05));
                require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]] <= 0x07ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
                uint256 var_f = 0x40 + ((msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0100]] << 0x05) + (0x20 + var_f));
                require(msg.data[0x04 + arg0 + 0x0120] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0120]] <= 0xffffffffffffffff);
                require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0120]) <= msg.data.length - (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0120]] << 0x05));
                if (0 >= msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0120]]) {
                    uint256 var_f = 0x40 + (0x20 + var_f + (msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0x0120]] << 0x05));
                    uint256 var_f = 0x40 + var_f;
                    uint256 var_f = var_f + 0xc0;
                    if (var_ax <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                        uint256 var_f = var_f + 0x20;
                        require(memory[0x20]);
                    } else {
                        if (0x03 <= 0x03) {
                            if (0x03 <= 0x03) {
                                if (0x03 <= 0x03) {
                                    require(0x03 > 0x03, CustomError_d78bce0c());
                                    revert CustomError_fce698f7();
                                }
                                revert CustomError_f645eedf();
                            }
                            revert("Signature does not match request");
                        }
                    }
                } else {
                    require(msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0120])] < msg.data.length - (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0120])) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
                    require(msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0120]) + msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0120])] + 0x40] < 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1 + (msg.data.length - (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0120]) + msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0120])])));
                    require(msg.data[msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0120]) + msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0120])] + 0x40] + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0120]) + msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0120])])] <= 0xffffffffffffffff);
                    require(msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0120]) + msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0120])] + 0x40] + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0120]) + msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0120])]) + 0x20 <= msg.data.length - msg.data[msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0120]) + msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0120])] + 0x40] + (0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0120]) + msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0x0120])])]);
                }
            } else {
                require(msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0])] == address(msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xe0])]));
            }
        } else {
            require(msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xa0])] == address(msg.data[0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xa0])]));
        }
    }
    
    /// @custom:selector    0xdb247f7f
    /// @custom:signature   Unresolved_db247f7f(address arg0, uint256 arg1, uint256 arg2) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_db247f7f(address arg0, uint256 arg1, uint256 arg2) public {
        require(true);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        payable(address(arg0)).transfer(arg2);
        require(success, "failed");
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   Unresolved_f2fde38b(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_f2fde38b(address arg0) public {
        require(true);
        require(msg.sender == unresolved_8da5cb5b, CustomError_118cdaa7());
        require(arg0, CustomError_1e4fbdf7());
        store_h = arg0 | store_h & 0xffffffffffffffffffffffff0000000000000000000000000000000000000000;
        emit Event_8be0079c(unresolved_8da5cb5b, arg0);
    }
}