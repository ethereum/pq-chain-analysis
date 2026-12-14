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
    uint256 public constant NONCE_TRACKER = 623194554547920903772846406316904679589847304556;
    
    uint256 store_a; // storage slot: 0x00
    
    error CustomError_00000000();
    
    /// @custom:selector    0x39d180ad
    /// @custom:signature   Unresolved_39d180ad(uint256 arg0, address arg1, uint256 arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_39d180ad(uint256 arg0, address arg1, uint256 arg2) public pure {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x60);
        require(arg0 <= 0xffffffffffffffff);
        require(0x04 + (msg.data.length - 0x04) - (0x04 + arg0) >= 0x60);
        if (!(var_a + 0x60 > 0xffffffffffffffff | var_a + 0x60 < var_a)) {
            uint256 var_a = var_a + 0x60;
            require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
            require(0x04 + arg0 + msg.data[0x04 + arg0] + 0x1f < 0x04 + (msg.data.length - 0x04));
            if (msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] <= 0xffffffffffffffff && !(var_a + ((msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) > 0xffffffffffffffff | var_a + ((msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) < var_a)) {
                uint256 var_a = var_a + ((msg.data[0x04 + arg0 + msg.data[0x04 + arg0]] + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0) + 0x20 + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                revert();
            }
        }
    }
    
    /// @custom:selector    0x5f1fd23a
    /// @custom:signature   Unresolved_5f1fd23a(uint256 arg0, address arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_5f1fd23a(uint256 arg0, address arg1, uint256 arg2, uint256 arg3) public payable {
        if (0x04 + (msg.data.length - 0x04) - 0x04 >= 0x60 && (arg0 <= 0xffffffffffffffff && (0x04 + arg0 + 0x1f < 0x04 + (msg.data.length - 0x04) && (msg.data[0x04 + arg0] <= 0xffffffffffffffff && (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] * 0x20 <= 0x04 + (msg.data.length - 0x04) && (arg2 <= 0xffffffffffffffff && (0x04 + arg2 + 0x1f < 0x04 + (msg.data.length - 0x04) && (msg.data[0x04 + arg2] <= 0xffffffffffffffff && 0x04 + arg2 + 0x20 + msg.data[0x04 + arg2] <= 0x04 + (msg.data.length - 0x04))))))))) {
            require(store_a - 0x02, CustomError_3ee5aeb5());
            store_a = 0x02;
            (bool success, bytes memory ret0) = address(0x6d2902a3d5f28d7a45e02b849f8bb93a5395096c).useNonce(); // call
            if (success) {
                uint256 var_b = var_b + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
                if (var_b + ret0.length - var_b >= 0x20 && 0 < msg.data[0x04 + arg0]) {
                    require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) - 0x5f);
                    require(0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) + 0x20 - (0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])) >= 0x20);
                    require(msg.data[0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] == address(msg.data[0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]));
                    if (0 < msg.data[0x04 + arg0]) {
                        require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) - 0x5f);
                        if (0 < msg.data[0x04 + arg0]) {
                            require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) - 0x5f);
                            require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]] < msg.data.length - (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) - 0x1f);
                            require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]] <= 0xffffffffffffffff);
                            require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]] + 0x20 <= msg.data.length - msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]]);
                            uint256 var_c = msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]] + 0x20:0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]] + 0x20 + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]]];
                            uint256 var_b = var_b + (0x20 + (0x1f + msg.data[0x04 + arg2]) / 0x20 * 0x20);
                            if (var_p <= 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0) {
                                require(memory[0x20]);
                            } else {
                                if (0 <= 0x03 && 0x03 <= 0x03) {
                                    if (!0x03) {
                                        require(0 == address(this), CustomError_c8c18cc7());
                                        if (0 >= msg.data[0x04 + arg0]) {
                                            store_a = 0x01;
                                        }
                                    } else {
                                        if (0x01 <= 0x03 && 0x03 <= 0x03) {
                                            if (0x02 <= 0x03 && 0x03 <= 0x03) {
                                                if (0x03 <= 0x03) {
                                                    require(0x03 > 0x03, CustomError_d78bce0c());
                                                }
                                                revert CustomError_fce698f7();
                                            }
                                            revert CustomError_f645eedf();
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        revert();
    }
    
    /// @custom:selector    0xa6d0ad61
    /// @custom:signature   Unresolved_a6d0ad61(uint256 arg0, uint256 arg1, address arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_a6d0ad61(uint256 arg0, uint256 arg1, address arg2, uint256 arg3) public payable {
        require(0x04 + (msg.data.length - 0x04) - 0x04 >= 0x20);
        require(arg0 <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x1f < 0x04 + (msg.data.length - 0x04));
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0] * 0x20 <= 0x04 + (msg.data.length - 0x04));
        require(msg.sender == address(this), CustomError_ccf8bb19());
        if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
            require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) - 0x5f);
            require(0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) + 0x20 - (0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])) >= 0x20);
            require(msg.data[0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])] == address(msg.data[0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]));
            if (0 < msg.data[0x04 + arg0]) {
                require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) - 0x5f);
                if (0 < msg.data[0x04 + arg0]) {
                    require(msg.data[0x04 + arg0 + 0x20] < msg.data.length - (0x04 + arg0 + 0x20) - 0x5f);
                    require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]] < msg.data.length - (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]) - 0x1f);
                    require(msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]] <= 0xffffffffffffffff);
                    require(0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]] + 0x20 <= msg.data.length - msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20] + msg.data[0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20]]]);
                    payable(address(address(msg.data[0x20 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]))).transfer(msg.data[0x40 + (0x04 + arg0 + 0x20 + msg.data[0x04 + arg0 + 0x20])]);
                    revert CustomError_182aa3cd();
                }
            }
        }
    }
}