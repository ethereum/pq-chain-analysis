// heimdall 0.9.2 (decompile), runtime code of 0xb4601ad7421d33720ef849bba9220399ce4aad15, read at block 26,660,000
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
    uint256 public constant BLACK_HOLE = 1;
    
    address public erc20TransferProxy;
    address public owner;
    address public copyERC721;
    address public transferProxyForDeprecated;
    address public transferProxy;
    
    event OwnershipTransferred(address, address);
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   renounceOwnership() public
    function renounceOwnership() public {
        require(msg.sender == (address(owner)), "Ownable: caller is not the owner");
        emit OwnershipTransferred(address(owner), 0);
        owner = uint96(owner);
    }
    
    /// @custom:selector    0x06cff8b1
    /// @custom:signature   Unresolved_06cff8b1(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, address arg5) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_06cff8b1(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, address arg5) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(arg5 == (address(arg5)));
        require(!((var_a + 0x60) < var_a) | ((var_a + 0x60) > 0xffffffffffffffff));
        uint256 var_a = var_a + 0x60;
        require(!((var_a + 0xa0) < var_a) | ((var_a + 0xa0) > 0xffffffffffffffff));
        var_a = var_a + 0xa0;
        require(arg0 == (address(arg0)));
        require(!((var_a + 0x60) < var_a) | ((var_a + 0x60) > 0xffffffffffffffff));
        require((arg0 + 0x40) == (address(arg0 + 0x40)));
        require(((arg0 + 0x40) + 0x40) < 0x06);
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   transferOwnership(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function transferOwnership(address arg0) public {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(owner)), "Ownable: caller is not the owner");
        require(address(arg0), "Ownable: new owner is the zero address");
        emit OwnershipTransferred(address(owner), address(arg0));
        owner = (address(arg0)) | (uint96(owner));
    }
}