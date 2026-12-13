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
    uint256 public unresolved_affed0e0; // storage slot: 0x00
    
    
    /// @custom:selector    0x3f707e6b
    /// @custom:signature   Unresolved_3f707e6b(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_3f707e6b(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x1f < 0x04 + (msg.data.length - 0x04));
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] * 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(msg.sender == address(this), "Invalid authority");
        if (unresolved_affed0e0 - type(uint256).max) {
            unresolved_affed0e0 += 0x01;
            if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
                require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) - 0x5f);
                require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20 - (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) >= 0x20);
                require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]] == address(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]));
                if (0 < msg.data[0x04 + arg0]) {
                    require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) - 0x5f);
                    if (0 < msg.data[0x04 + arg0]) {
                        require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) - 0x5f);
                        require(msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] < msg.data.length - (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) - 0x1f);
                        require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]] <= 0xffffffffffffffff);
                        require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] + 0x20 <= msg.data.length - msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]]);
                        payable(address(address(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]))).transfer(msg.data[0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]);
                        revert("Call reverted");
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x6171d1c9
    /// @custom:signature   Unresolved_6171d1c9(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_6171d1c9(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x40);
        require(arg0 <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x1f < 0x04 + (msg.data.length - 0x04));
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] * 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(arg1 <= 0xffffffffffffffff);
        require(0x04 + arg1 + 0x1f < 0x04 + (msg.data.length - 0x04));
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        require(0x04 + arg1 + 0x20 + msg.data[0x04 + arg1] <= 0x04 + (msg.data.length - 0x04));
        if (0 >= msg.data[0x04 + arg0]) {
            uint256 var_d = 0x20 + var_d + 0x20 + var_e;
            require(msg.data[0x04 + arg1] == 0x41, "Invalid sig length");
            uint256 var_d = 0x20 + var_d;
            address var_n = ecrecover(keccak256(memory[0x20 + var_d:0x20 + var_d + var_h]), uint8(msg.data[0x04 + arg1 + 0x20 + 0x40]), msg.data[0x04 + arg1 + 0x20], msg.data[0x04 + arg1 + 0x20 + 0x20]);
            require(memory[0x20]);
            require(address(var_n) == address(this), "Invalid signature");
            if (unresolved_affed0e0 - type(uint256).max) {
                unresolved_affed0e0 += 0x01;
                if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
                    require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) - 0x5f);
                    require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20 - (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) >= 0x20);
                    require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]] == address(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]));
                    if (0 < msg.data[0x04 + arg0]) {
                        require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) - 0x5f);
                        if (0 < msg.data[0x04 + arg0]) {
                            require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) - 0x5f);
                            require(msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] < msg.data.length - (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) - 0x1f);
                            require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]] <= 0xffffffffffffffff);
                            require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] + 0x20 <= msg.data.length - msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]]);
                            payable(address(address(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]))).transfer(msg.data[0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]);
                            revert("Call reverted");
                        }
                    }
                }
            }
        } else {
            if (0 < msg.data[0x04 + arg0]) {
                require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) - 0x5f);
                require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + 0x20 - (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) >= 0x20);
                require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]] == address(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]));
                if (0 < msg.data[0x04 + arg0]) {
                    require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) - 0x5f);
                    if (0 < msg.data[0x04 + arg0]) {
                        require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) - 0x5f);
                        require(msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] < msg.data.length - (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) - 0x1f);
                        require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]] <= 0xffffffffffffffff);
                        require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] + 0x20 <= msg.data.length - msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]]);
                    }
                }
            }
        }
    }
}