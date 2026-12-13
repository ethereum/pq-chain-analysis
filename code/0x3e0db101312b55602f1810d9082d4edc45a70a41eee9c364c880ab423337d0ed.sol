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
    mapping(uint256 => bytes32) storage_map_a; // storage slot: 0x00
    
    error CustomError_00000000();
    event Swept(address, uint256);
    
    /// @custom:selector    0x3c5c1829
    /// @custom:signature   Unresolved_3c5c1829(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_3c5c1829(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(address(this) == msg.sender, CustomError_82b42900());
        if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
            require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
            require(msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x20 - (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)) >= 0x20);
            require(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)] == address(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)]));
            if (0 < msg.data[0x04 + arg0]) {
                require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
                if (0 < msg.data[0x04 + arg0]) {
                    require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
                    require(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x40] < msg.data.length - (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                    require(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x40]] <= 0xffffffffffffffff);
                    require(0x20 + (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x40]) <= msg.data.length - msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20) + 0x40]]);
                    payable(address(address(msg.data[msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20)]))).transfer(msg.data[0x20 + (msg.data[0x04 + arg0 + 0x20] + (0x04 + arg0 + 0x20))]);
                    require(ret0.length == 0);
                    require(success);
                }
            }
        }
    }
    
    /// @custom:selector    0x6717e41c
    /// @custom:signature   Unresolved_6717e41c(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_6717e41c(uint256 arg0) public view returns (bool) {
        return storage_map_a[arg0].field_0;
    }
    
    /// @custom:selector    0xc136429d
    /// @custom:signature   Unresolved_c136429d(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_c136429d(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(true);
        require(arg4 <= 0xffffffffffffffff);
        require(msg.data.length > 0x04 + arg4 + 0x1f);
        require(msg.data[0x04 + arg4] <= 0xffffffffffffffff);
        require(block.timestamp <= arg3, CustomError_203d82d8());
        require(!storage_map_a[arg2].field_0, CustomError_1f6d5aef());
        storage_map_a[arg2] = 0x01 | 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00 & storage_map_a[arg2];
        if (msg.data[0x04 + arg0] <= 0xffffffffffffffff && 0 < msg.data[0x04 + arg0]) {
            require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
            require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]] <= 0xffffffffffffffff);
            require(0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) <= msg.data.length - (msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]] << 0x05));
            if (msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]] <= 0xffffffffffffffff) {
                uint256 var_d = var_d + (0x20 + 0x20 * msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]);
                if (0 >= msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]) {
                    uint256 var_d = 0x20 + var_d;
                } else {
                    if (0 < msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]) {
                        require(msg.data[0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] < msg.data.length - (0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
                        require(msg.data[0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] + (0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])) + 0x20 - (msg.data[0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] + (0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]))) >= 0x20);
                        require(msg.data[msg.data[0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] + (0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]))] == address(msg.data[msg.data[0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] + (0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]))]));
                        require(msg.data[msg.data[0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] + (0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])) + 0x40] < msg.data.length - (msg.data[0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] + (0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]))) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                        require(msg.data[msg.data[0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] + (0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])) + msg.data[msg.data[0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] + (0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])) + 0x40]] <= 0xffffffffffffffff);
                        require(0x20 + (msg.data[0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] + (0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])) + msg.data[msg.data[0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] + (0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])) + 0x40]) <= msg.data.length - msg.data[msg.data[0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] + (0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])) + msg.data[msg.data[0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] + (0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])) + 0x40]]);
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xd1084123
    /// @custom:signature   Unresolved_d1084123(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_d1084123(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(true);
        require(address(this) == msg.sender, CustomError_82b42900());
        if (0 >= msg.data[0x04 + arg0]) {
            if (arg1 && address(this).balance) {
                payable(address(arg1)).transfer(address(this).balance);
                require(success, "sweep failed");
                emit Swept(arg1, address(this).balance);
            }
        } else {
            if (0 < msg.data[0x04 + arg0]) {
                require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
                require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]] <= 0xffffffffffffffff);
                require(0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) <= msg.data.length - (msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]] << 0x05));
                if (0 >= msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]) {
                    require(address(this).code.length);
                    (bool success, bytes memory ret0) = address(address(this)).Unresolved_3c5c1829(0x20); // call
                } else {
                    require(msg.data[0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] < msg.data.length - (0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
                    require(msg.data[0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) + msg.data[0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]] == address(msg.data[0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) + msg.data[0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]]));
                    require(msg.data[0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) + msg.data[0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] + 0x40] < 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1 + (msg.data.length - (0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) + msg.data[0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])])));
                    require(msg.data[msg.data[0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) + msg.data[0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] + 0x40] + (0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) + msg.data[0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])])] <= 0xffffffffffffffff);
                    require(msg.data[0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) + msg.data[0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] + 0x40] + (0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) + msg.data[0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]) + 0x20 <= msg.data.length - msg.data[msg.data[0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) + msg.data[0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] + 0x40] + (0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) + msg.data[0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])])]);
                }
            }
        }
    }
}