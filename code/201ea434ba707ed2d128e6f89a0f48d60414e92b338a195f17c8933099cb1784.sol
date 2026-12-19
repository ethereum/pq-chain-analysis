// heimdall 0.9.2 (decompile), runtime code of 0x3e46b3b413c31dda037ca8a780883495aceac226, read at block 26,660,000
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
    address public constant unresolved_8da5cb5b = 0xAddress(0x0000000000000000000000000000000000000000);
    uint256 public constant unresolved_b0d691fe = 150797238586684342137401109178576904242;
    
    error CustomError_00000000();
    
    /// @custom:selector    0x19822f7c
    /// @custom:signature   Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0120);
        require(!0x71727de22e5e9d8baf0edac6f37da032 == msg.sender);
        require(arg0 + (msg.data[arg0 + 0x0104]) > 0xffffffffffffffff);
        require(arg0 + (msg.data[arg0 + 0x0104]) > 0xffffffffffffffff, CustomError_f645eedf());
        require(((var_d + (uint248(0x1f + (0x20 + (0x1f + (arg0 + (msg.data[arg0 + 0x0104]))))))) < var_d) | ((var_d + (uint248(0x1f + (0x20 + (0x1f + (arg0 + (msg.data[arg0 + 0x0104]))))))) > 0xffffffffffffffff), CustomError_f645eedf());
        uint256 var_d = var_d + (uint248(0x1f + (0x20 + (0x1f + (arg0 + (msg.data[arg0 + 0x0104]))))));
        var_f = msg.data[36:36];
        require(var_d.length - 0x41, CustomError_f645eedf());
        require(var_h > 0x7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0, CustomError_f645eedf());
        require(!(0x04 > 0x03), CustomError_f645eedf());
        require(0x03, CustomError_f645eedf());
        require(address(this) - 0, CustomError_f645eedf());
        require(arg2, CustomError_f645eedf());
        (bool success, bytes memory ret0) = address(0x71727de22e5e9d8baf0edac6f37da032).transfer(arg2);
        require(!ret0.length, CustomError_f645eedf());
        return 0x01;
        return 0x01;
        require(arg2, CustomError_f645eedf());
        return 0;
        require(!(0x04 > 0x03), CustomError_f645eedf());
        require(0x02, CustomError_f645eedf());
        require(!(0x04 > 0x03), CustomError_fce698f7());
        require(0x01, CustomError_fce698f7());
        require(!(0x04 > 0x03), CustomError_d78bce0c());
        require(0x03 == 0x03, CustomError_d78bce0c());
        var_a = 0xd78bce0c00000000000000000000000000000000000000000000000000000000;
        address var_a = ecrecover(keccak256(var_a), bytes1(var_j), var_f, var_h);
        require(!var_m);
        if (!address(var_a)) {
        }
    }
    
    /// @custom:selector    0x47e1da2a
    /// @custom:signature   Unresolved_47e1da2a(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_47e1da2a(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(!0x71727de22e5e9d8baf0edac6f37da032 == msg.sender);
        require(0 < (arg0));
        require(!0 < (arg0));
        require(address(0 + (arg0 + 0x20)) - (0 + (arg0 + 0x20)));
        require(!0 < (arg1));
        require(!0 < (arg2));
        require((arg2 + 0x20) + ((arg2 + 0x20) + 0) > 0xffffffffffffffff);
        (bool success, bytes memory ret0) = address(0 + (arg0 + 0x20)).transfer(0 + (arg1 + 0x20));
        require(!ret0.length);
        require(ret0.length > 0xffffffffffffffff);
        require(((var_e + (uint248(0x1f + (0x20 + (0x1f + ret0.length))))) < var_e) | ((var_e + (uint248(0x1f + (0x20 + (0x1f + ret0.length))))) > 0xffffffffffffffff));
    }
}