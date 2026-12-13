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
    mapping(address => uint256) public unresolved_9ba28d2f; // storage slot: 0x00
    
    error CustomError_00000000();
    
    /// @custom:selector    0x09c9775b
    /// @custom:signature   Unresolved_09c9775b(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, address arg4, uint256 arg5, uint256 arg6, uint256 arg7) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_09c9775b(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, address arg4, uint256 arg5, uint256 arg6, uint256 arg7) public {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
            require(msg.data[0x20 + (0x04 + arg0)] < msg.data.length - (0x20 + (0x04 + arg0)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff21);
            require(msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0)) + 0x20 - (msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0))) >= 0x20);
            require(msg.data[msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0))] == address(msg.data[msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0))]));
            if (0 < msg.data[0x04 + arg0]) {
                require(msg.data[0x20 + (0x04 + arg0)] < msg.data.length - (0x20 + (0x04 + arg0)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff21);
                require(msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0)) + 0x40 - (0x20 + (msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0)))) >= 0x20);
                require(msg.data[0x20 + (msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0)))] == address(msg.data[0x20 + (msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0)))]));
                if (0 < msg.data[0x04 + arg0]) {
                    require(msg.data[0x20 + (0x04 + arg0)] < msg.data.length - (0x20 + (0x04 + arg0)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff21);
                    if (0 < msg.data[0x04 + arg0]) {
                        require(msg.data[0x20 + (0x04 + arg0)] < msg.data.length - (0x20 + (0x04 + arg0)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff21);
                        require(msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0)) + 0x80 - (0x60 + (msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0)))) >= 0x20);
                        require(msg.data[0x60 + (msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0)))] == address(msg.data[0x60 + (msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0)))]));
                        if (address(msg.data[msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0))]) && 0 < msg.data[0x04 + arg0]) {
                            require(msg.data[0x20 + (0x04 + arg0)] < msg.data.length - (0x20 + (0x04 + arg0)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff21);
                            if (0 < msg.data[0x04 + arg0]) {
                                require(msg.data[0x20 + (0x04 + arg0)] < msg.data.length - (0x20 + (0x04 + arg0)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff21);
                                if (0 < msg.data[0x04 + arg0]) {
                                    require(msg.data[0x20 + (0x04 + arg0)] < msg.data.length - (0x20 + (0x04 + arg0)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff21);
                                    require(msg.data[msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0)) + 0xc0] < msg.data.length - (msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0))) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                                    require(msg.data[msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0)) + msg.data[msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0)) + 0xc0]] <= 0xffffffffffffffff);
                                    require(0x20 + (msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0)) + msg.data[msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0)) + 0xc0]) <= msg.data.length - msg.data[msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0)) + msg.data[msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0)) + 0xc0]]);
                                    (bool success, bytes memory ret0) = address(address(msg.data[0x60 + (msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0)))])).Unresolved_00000000(var_q); // call
                                    revert CustomError_6f43605f();
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x18193962
    /// @custom:signature   Unresolved_18193962(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_18193962(address arg0) public pure {
        require(true);
    }
    
    /// @custom:selector    0x5e30efc6
    /// @custom:signature   Unresolved_5e30efc6(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_5e30efc6(address arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public {
        require(true);
        require(arg4 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg4] <= 0xffffffffffffffff);
        require(block.timestamp <= arg3, CustomError_203d82d8());
        if (0x01 <= arg2 + 0x01) {
            require(unresolved_9ba28d2f[address(this)] - (arg2 + 0x01), CustomError_82b42900());
            uint256 var_j = var_j + 0xe0;
            uint256 var_j = var_j + 0xc0;
            require(0x41 == var_s, "sig");
            if (var_y >= 0x1b) {
                uint256 var_j = 0x20 + var_j;
                require(memory[0x20]);
                require(address(this) == address(var_ag), CustomError_05312688());
                if (0x01 <= arg2 + 0x01) {
                    unresolved_9ba28d2f[address(this)] = arg2 + 0x01;
                    payable(address(arg0)).transfer(arg1);
                    require(success, CustomError_81063e51());
                }
            } else {
                if (0x1b + uint8(var_y) <= 0xff) {
                    uint256 var_j = 0x20 + var_j;
                    revert();
                }
            }
        }
    }
    
    /// @custom:selector    0x8f548e40
    /// @custom:signature   Unresolved_8f548e40(uint256 arg0, address arg1, uint256 arg2, address arg3, uint256 arg4, uint256 arg5, uint256 arg6) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_8f548e40(uint256 arg0, address arg1, uint256 arg2, address arg3, uint256 arg4, uint256 arg5, uint256 arg6) public {
        require(arg0 <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x80 - (0x04 + arg0 + 0x60) >= 0x20);
        require(msg.data[0x04 + arg0 + 0x60] == address(msg.data[0x04 + arg0 + 0x60]));
        require(0x04 + arg0 + 0x40 - (0x04 + arg0 + 0x20) >= 0x20);
        require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
        require(msg.data[0x04 + arg0 + 0xc0] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xc0]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xc0]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xc0]]);
        (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg0 + 0x60])).Unresolved_00000000(var_n); // call
        require(success, CustomError_6f43605f());
    }
    
    /// @custom:selector    0xa771d2f5
    /// @custom:signature   Unresolved_a771d2f5(uint256 arg0, address arg1, uint256 arg2, address arg3, uint256 arg4, uint256 arg5, uint256 arg6) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_a771d2f5(uint256 arg0, address arg1, uint256 arg2, address arg3, uint256 arg4, uint256 arg5, uint256 arg6) public {
        require(arg0 <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x80 - (0x04 + arg0 + 0x60) >= 0x20);
        require(msg.data[0x04 + arg0 + 0x60] == address(msg.data[0x04 + arg0 + 0x60]));
        require(0x04 + arg0 + 0x20 - (0x04 + arg0) >= 0x20);
        require(msg.data[0x04 + arg0] == address(msg.data[0x04 + arg0]));
        require(0x04 + arg0 + 0x40 - (0x04 + arg0 + 0x20) >= 0x20);
        require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
        require(msg.data[0x04 + arg0 + 0xc0] < msg.data.length - (0x04 + arg0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
        require(msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xc0]] <= 0xffffffffffffffff);
        require(0x20 + (0x04 + arg0 + msg.data[0x04 + arg0 + 0xc0]) <= msg.data.length - msg.data[0x04 + arg0 + msg.data[0x04 + arg0 + 0xc0]]);
        (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg0 + 0x60])).Unresolved_00000000(var_o); // call
        require(success, CustomError_6f43605f());
    }
}