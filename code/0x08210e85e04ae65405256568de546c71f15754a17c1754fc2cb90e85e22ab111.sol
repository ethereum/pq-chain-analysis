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
    
    /// @custom:selector    0x8f84822e
    /// @custom:signature   sweepErc20(address[] arg0, bytes32 arg1, bytes32 arg2, bytes32 arg3, bytes32 arg4, uint8 arg5) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["bool", "uint8", "bytes1", "int8"]
    function sweepErc20(address[] arg0, bytes32 arg1, bytes32 arg2, bytes32 arg3, bytes32 arg4, uint8 arg5) public {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg5 == uint8(arg5));
        uint256 var_g = var_g + 0x20;
        address var_n = ecrecover(keccak256(memory[0x20 + var_g:0x20 + var_g + var_j]), uint8(arg5), arg3, arg4);
        require(memory[0x20]);
        require(address(var_n) == address(this), "invalid attestation");
        if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
            require(0x04 + arg0 + 0x20 + 0x20 - (0x04 + arg0 + 0x20) >= 0x20);
            require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
            (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg0 + 0x20])).Unresolved_70a08231(address(this), var_p); // staticcall
            require(success);
            uint256 var_g = var_g + (ret0.length + 0x1f & 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0);
            require(var_g + ret0.length - var_g >= 0x20);
            if (0 < msg.data[0x04 + arg0]) {
                require(0x04 + arg0 + 0x20 + 0x20 - (0x04 + arg0 + 0x20) >= 0x20);
                require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
                payable(address(address(msg.data[0x04 + arg0 + 0x20]))).transfer(0);
                require(ret0.length == 0, "approve failed");
                if (!success) {
                    require(success, "approve failed");
                    if (0 < msg.data[0x04 + arg0]) {
                        if (0x04 + arg0 + 0x20 + 0x20 - (0x04 + arg0 + 0x20) >= 0x20 && msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20])) {
                            address var_v = address(msg.data[0x04 + arg0 + 0x20]);
                            if (address(0x3fc2640f8529cfafc5bf47ca2bcd05eb51d94c7b).code.length) {
                                (bool success, bytes memory ret0) = address(0x3fc2640f8529cfafc5bf47ca2bcd05eb51d94c7b).Unresolved_db9751af(var_v); // call
                            }
                        }
                        revert();
                    }
                } else {
                    require(!var_aa);
                }
            }
        }
    }
    
    /// @custom:selector    0xd54508e8
    /// @custom:signature   sweepEth(bytes32 arg0, bytes32 arg1, bytes32 arg2, bytes32 arg3, uint8 arg4) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["bool", "uint8", "bytes1", "int8"]
    function sweepEth(bytes32 arg0, bytes32 arg1, bytes32 arg2, bytes32 arg3, uint8 arg4) public {
        require(arg4 == uint8(arg4));
        uint256 var_g = var_g + 0x20;
        address var_n = ecrecover(keccak256(memory[0x20 + var_g:0x20 + var_g + var_j]), uint8(arg4), arg2, arg3);
        require(memory[0x20]);
        require(address(var_n) == address(this), "invalid attestation");
        if (address(this).balance) {
            require(address(0x3fc2640f8529cfafc5bf47ca2bcd05eb51d94c7b).code.length);
            (bool success, bytes memory ret0) = address(0x3fc2640f8529cfafc5bf47ca2bcd05eb51d94c7b).depositEth{ value: address(this).balance }(arg0, arg1); // call
            require(success);
        }
    }
    
    /// @custom:selector    0x3a7ce054
    /// @custom:signature   Unresolved_3a7ce054(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, bool arg6) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_3a7ce054(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, bool arg6) public {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        require(arg1 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg1] <= 0xffffffffffffffff);
        if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
            require(0x04 + arg0 + 0x20 + 0x20 - (0x04 + arg0 + 0x20) >= 0x20);
            require(msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]));
            require(0x04 + arg0 + 0x20 + 0xc0 - (0x04 + arg0 + 0x20 + 0xa0) >= 0x20);
            require(msg.data[0x04 + arg0 + 0x20 + 0xa0] == uint8(msg.data[0x04 + arg0 + 0x20 + 0xa0]));
            if (0 >= msg.data[0x04 + arg1]) {
                if (address(msg.data[0x04 + arg0 + 0x20]).code.length) {
                    (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg0 + 0x20])).Unresolved_8f84822e(0xc0); // call
                }
                revert();
            } else {
                require(msg.data[0x04 + arg1 + 0x20] == address(msg.data[0x04 + arg1 + 0x20]));
            }
        }
    }
    
    /// @custom:selector    0x509181f7
    /// @custom:signature   Unresolved_509181f7(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, bool arg6) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_509181f7(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, bool arg6) public {
        require(arg0 <= 0xffffffffffffffff);
        require(msg.data[0x04 + arg0] <= 0xffffffffffffffff);
        if (0 < msg.data[0x04 + arg0] && 0 < msg.data[0x04 + arg0]) {
            if (0x04 + arg0 + 0x20 + 0x20 - (0x04 + arg0 + 0x20) >= 0x20 && (msg.data[0x04 + arg0 + 0x20] == address(msg.data[0x04 + arg0 + 0x20]) && (0x04 + arg0 + 0x20 + 0xc0 - (0x04 + arg0 + 0x20 + 0xa0) >= 0x20 && msg.data[0x04 + arg0 + 0x20 + 0xa0] == uint8(msg.data[0x04 + arg0 + 0x20 + 0xa0])))) {
                uint256 var_b = msg.data[0x04 + arg0 + 0x20 + 0x20];
                if (address(msg.data[0x04 + arg0 + 0x20]).code.length) {
                    (bool success, bytes memory ret0) = address(address(msg.data[0x04 + arg0 + 0x20])).Unresolved_d54508e8(var_b); // call
                }
            }
            revert();
        }
    }
}