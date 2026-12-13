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
    uint256 public constant hotWallet = 1101915778699596434139814077676523893171666329379;
    
    uint256 public unresolved_affed0e0; // storage slot: 0x00
    
    
    /// @custom:selector    0x6171d1c9
    /// @custom:signature   Unresolved_6171d1c9(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_6171d1c9(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data.length > 0x04 + arg0 + 0x1f);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        if (0 >= msg.data[0x04 + arg0]) {
            require(msg.data[0x04 + arg1] == 0x41, "EIP7702: invalid sig length");
            require(0 <= 0x20);
            require(0x20 <= msg.data[0x04 + arg1]);
            if (0x20 >= 0x20) {
                require(0x20 <= 0x40);
                require(0x40 <= msg.data[0x04 + arg1]);
                if (0x40 < msg.data[0x04 + arg1] && msg.data[0x40 + (0x04 + arg1 + 0x20)] >> 0xf8 < 0x1b) {
                    require(0x1b + uint8(msg.data[0x40 + (0x04 + arg1 + 0x20)] >> 0xf8) > 0xff, "EIP7702: invalid v");
                }
            } else {
                require(0x20 <= 0x40);
                require(0x40 <= msg.data[0x04 + arg1]);
                if (0x20 >= 0x20) {
                    if (0x40 < msg.data[0x04 + arg1] && msg.data[0x40 + (0x04 + arg1 + 0x20)] >> 0xf8 < 0x1b) {
                        require(0x1b + uint8(msg.data[0x40 + (0x04 + arg1 + 0x20)] >> 0xf8) > 0xff, "EIP7702: invalid v");
                    }
                } else {
                    if (0x40 < msg.data[0x04 + arg1]) {
                        if (msg.data[0x40 + (0x04 + arg1 + 0x20)] >> 0xf8 >= 0x1b) {
                            require(0x1b == uint8(msg.data[0x40 + (0x04 + arg1 + 0x20)] >> 0xf8), "EIP7702: invalid v");
                            require(msg.data[0x20 + (0x04 + arg1 + 0x20)] <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, "EIP7702: invalid s");
                            uint256 var_g = var_g + 0x20;
                            require(memory[0x20]);
                            require(address(var_t), "EIP7702: zero signer");
                            require(address(var_t) == address(this), "EIP7702: invalid signature");
                            if (unresolved_affed0e0 + 0x01) {
                                unresolved_affed0e0 += 0x01;
                                if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
                                    require(msg.data[0x20 + (0x04 + arg0)] < msg.data.length - (0x20 + (0x04 + arg0)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
                                    if (0 < msg.data[0x04 + arg0]) {
                                        require(msg.data[0x20 + (0x04 + arg0)] < msg.data.length - (0x20 + (0x04 + arg0)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
                                        require(msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0)) + 0x20 - (msg.data[0x20 + (0x04 + arg0)] + (0x20 + (0x04 + arg0))) >= 0x20);
                                    }
                                }
                            }
                        } else {
                            if (0x1b + uint8(msg.data[0x40 + (0x04 + arg1 + 0x20)] >> 0xf8) <= 0xff) {
                                require(0x1b == uint8(0x1b + uint8(msg.data[0x40 + (0x04 + arg1 + 0x20)] >> 0xf8)), "EIP7702: invalid v");
                                require(msg.data[0x20 + (0x04 + arg1 + 0x20)] <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, "EIP7702: invalid s");
                                uint256 var_g = var_g + 0x20;
                                require(!memory[0x20], "EIP7702: zero signer");
                            }
                        }
                    }
                }
            }
        } else {
            require(msg.data[0x20 + (0x04 + arg0)] < msg.data.length - (0x20 + (0x04 + arg0)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa1);
            require(msg.data[0x20 + (0x04 + arg0) + msg.data[0x20 + (0x04 + arg0)]] == address(msg.data[0x20 + (0x04 + arg0) + msg.data[0x20 + (0x04 + arg0)]]));
            require(msg.data[0x20 + (0x04 + arg0) + msg.data[0x20 + (0x04 + arg0)] + 0x40] < msg.data.length - (0x20 + (0x04 + arg0) + msg.data[0x20 + (0x04 + arg0)]) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe1);
            require(msg.data[msg.data[0x20 + (0x04 + arg0) + msg.data[0x20 + (0x04 + arg0)] + 0x40] + (0x20 + (0x04 + arg0) + msg.data[0x20 + (0x04 + arg0)])] <= 0xffffffffffffffff);
            require(msg.data[0x20 + (0x04 + arg0) + msg.data[0x20 + (0x04 + arg0)] + 0x40] + (0x20 + (0x04 + arg0) + msg.data[0x20 + (0x04 + arg0)]) + 0x20 <= msg.data.length - msg.data[msg.data[0x20 + (0x04 + arg0) + msg.data[0x20 + (0x04 + arg0)] + 0x40] + (0x20 + (0x04 + arg0) + msg.data[0x20 + (0x04 + arg0)])]);
        }
    }
}