// heimdall 0.9.2 (decompile), runtime code of 0x1070ee167b3b0bfb461b458cbb9c51b806621ff5, read at block 26,660,000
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
    uint256 public constant unresolved_8da5cb5b = 176548729252822071361551507596713198773709077377;
    uint256 public constant unresolved_b0d691fe = 150797238586684342137401109178576904242;
    
    error CustomError_00000000();
    
    /// @custom:selector    0xa9059cbb
    /// @custom:signature   Unresolved_a9059cbb(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_a9059cbb(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(!(0x71727de22e5e9d8baf0edac6f37da032 == msg.sender), CustomError_ea8e4eb5());
        require(!(0x71727de22e5e9d8baf0edac6f37da032 == msg.sender), CustomError_ea8e4eb5());
        return 0x01;
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   Unresolved_095ea7b3(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_095ea7b3(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(!(0x71727de22e5e9d8baf0edac6f37da032 == msg.sender), CustomError_ea8e4eb5());
        require(!(0x71727de22e5e9d8baf0edac6f37da032 == msg.sender), CustomError_ea8e4eb5());
        return 0x01;
    }
    
    /// @custom:selector    0x19822f7c
    /// @custom:signature   Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_19822f7c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0120);
        require(msg.sender - 0x71727de22e5e9d8baf0edac6f37da032);
        require(((var_d + (uint248((((var_d + 0x20) + 0x3c) - var_d) + 0x1f))) > 0xffffffffffffffff) | ((var_d + (uint248((((var_d + 0x20) + 0x3c) - var_d) + 0x1f))) < var_d));
        require(arg0 + (msg.data[arg0 + 0x0104]) > 0xffffffffffffffff);
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffbf + (arg0 + (msg.data[arg0 + 0x0104])));
        require(((0x20 + (arg0 + (msg.data[arg0 + 0x0104]))) + 0x40) < 0x1b);
        address var_e = ecrecover(keccak256(var_h), bytes1((0x20 + (arg0 + (msg.data[arg0 + 0x0104]))) + 0x40), (0x20 + (arg0 + (msg.data[arg0 + 0x0104]))), (0x20 + (0x20 + (arg0 + (msg.data[arg0 + 0x0104])))));
        require(!var_l);
        require(!(!address(var_e)), CustomError_5cd5d233());
        require(!(0x1eecb804b4307a269df1e5066a20794f93dc7b81 == (address(var_e))), CustomError_5cd5d233());
        require(arg2, CustomError_5cd5d233());
        (bool success, bytes memory ret0) = address(msg.sender).transfer(arg2);
        require(!ret0.length, CustomError_5cd5d233());
        return 0;
        require(ret0.length > 0xffffffffffffffff, CustomError_5cd5d233());
        return 0;
        require((bytes1((0x20 + (arg0 + (msg.data[arg0 + 0x0104]))) + 0x40) + 0x1b) > 0xff);
    }
    
    /// @custom:selector    0x6b578339
    /// @custom:signature   Unresolved_6b578339(address arg0) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_6b578339(address arg0) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(!(0x71727de22e5e9d8baf0edac6f37da032 == msg.sender), CustomError_ea8e4eb5());
        require(!(0x71727de22e5e9d8baf0edac6f37da032 == msg.sender), CustomError_ea8e4eb5());
    }
}