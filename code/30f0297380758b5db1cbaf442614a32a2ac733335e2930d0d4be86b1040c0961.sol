// heimdall 0.9.2 (decompile), runtime code of 0x4b98f62d0541f6084a3d7f46756c1464a5dea212, read at block 26,690,000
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
    uint256 public constant entryPoint = 383729645941358223586800115189053225969362399496;
    uint256 public constant verifyingSigner = 864057518673560389876186499981967859394145064;
    
    address public pendingOwner;
    address public owner;
    
    event OwnershipTransferred(address, address);
    error OwnableUnauthorizedAccount(address);
    event OwnershipTransferStarted(address, address);
    
    /// @custom:selector    0xc399ec88
    /// @custom:signature   getDeposit() public returns (uint256)
    function getDeposit() public returns (uint256) {
        address var_b = address(this);
        (bool success, bytes memory ret0) = address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).Unresolved_70a08231(var_b); // staticcall
        uint256 var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        require(var_d == (var_d));
        return var_d;
    }
    
    /// @custom:selector    0x0396cb60
    /// @custom:signature   addStake(uint32 arg0) public payable
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function addStake(uint32 arg0) public payable {
        require(arg0 == (uint32(arg0)));
        require(address(owner / 0x01) == (address(msg.sender)), CustomError_118cdaa7());
        var_b = uint32(arg0);
        require(address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).code.length);
        (bool success, bytes memory ret0) = address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).{ value: msg.value }Unresolved_0396cb60(var_b); // call
    }
    
    /// @custom:selector    0x94d4ad60
    /// @custom:signature   Unresolved_94d4ad60(uint256 arg0, uint48 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint48", "bytes6", "int48"]
    function Unresolved_94d4ad60(uint256 arg0, uint48 arg1) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!0x34 > (arg0));
        require(!(arg0) > (arg0));
        require(!((((0x04 + arg0) + 0x20) + 0x34) + (arg0 - 0x34) - (((0x04 + arg0) + 0x20) + 0x34)) < 0x40);
        require((((arg0 + 0x20) + 0x34) + 0) == (uint48(((arg0 + 0x20) + 0x34) + 0)));
    }
    
    /// @custom:selector    0x7c627b21
    /// @custom:signature   Unresolved_7c627b21(uint256 arg0, uint256 arg1, uint256 arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_7c627b21(uint256 arg0, uint256 arg1, uint256 arg2) public pure {
        require(arg0 < 0x03);
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        require(arg2 == arg2);
    }
    
    /// @custom:selector    0x205c2878
    /// @custom:signature   withdrawTo(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function withdrawTo(address arg0, uint256 arg1) public {
        require(arg0 == (address(arg0)));
        require(arg1 == arg1);
        require(address(owner / 0x01) == (address(msg.sender)), CustomError_118cdaa7());
        var_b = address(arg0);
        require(address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).code.length);
        (bool success, bytes memory ret0) = address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).Unresolved_205c2878(var_b); // call
    }
    
    /// @custom:selector    0x5829c5f5
    /// @custom:signature   Unresolved_5829c5f5(uint256 arg0, uint48 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint48", "bytes6", "int48"]
    function Unresolved_5829c5f5(uint256 arg0, uint48 arg1) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(arg1 == (uint48(arg1)));
    }
    
    /// @custom:selector    0xbb9fe6bf
    /// @custom:signature   unlockStake() public
    function unlockStake() public {
        require(address(owner / 0x01) == (address(msg.sender)), CustomError_118cdaa7());
        require(address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).code.length);
        (bool success, bytes memory ret0) = address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).unlockStake(); // call
    }
    
    /// @custom:selector    0x52b7512c
    /// @custom:signature   Unresolved_52b7512c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_52b7512c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view {
        require(!arg0 > 0xffffffffffffffff);
        require(arg1 == arg1);
        require(arg2 == arg2);
        require(address(msg.sender) == 0x4337084d9e255ff0702461cf8895ce9e3b5ff108);
        require(!(arg0 + (0xe0 + (arg0))) > 0xffffffffffffffff);
        require(!0x34 > (arg0 + (0xe0 + (arg0))));
        require(!(arg0 + (0xe0 + (arg0))) > (arg0 + (0xe0 + (arg0))));
        require(!((((0x04 + arg0) + (0xe0 + (arg0)) + 0x20) + 0x34) + (arg0 + (0xe0 + (arg0)) - 0x34) - (((0x04 + arg0) + (0xe0 + (arg0)) + 0x20) + 0x34)) < 0x40);
        require((((arg0 + (0xe0 + (arg0)) + 0x20) + 0x34) + 0) == (uint48(((arg0 + (0xe0 + (arg0)) + 0x20) + 0x34) + 0)));
    }
    
    /// @custom:selector    0xc23a5cea
    /// @custom:signature   withdrawStake(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function withdrawStake(address arg0) public {
        require(arg0 == (address(arg0)));
        require(address(owner / 0x01) == (address(msg.sender)), CustomError_118cdaa7());
        var_b = address(arg0);
        require(address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).code.length);
        (bool success, bytes memory ret0) = address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).Unresolved_c23a5cea(var_b); // call
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   renounceOwnership() public
    function renounceOwnership() public {
        require(address(owner / 0x01) == (address(msg.sender)), CustomError_118cdaa7());
        pendingOwner = uint96(pendingOwner);
        owner = 0 | (uint96(owner));
        emit OwnershipTransferred(address(owner / 0x01), 0);
    }
    
    /// @custom:selector    0x79ba5097
    /// @custom:signature   acceptOwnership() public
    function acceptOwnership() public {
        require(address(pendingOwner / 0x01) == (address(msg.sender)), CustomError_118cdaa7());
        pendingOwner = uint96(pendingOwner);
        owner = (address(msg.sender) * 0x01) | (uint96(owner));
        emit OwnershipTransferred(address(owner / 0x01), address(msg.sender));
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   transferOwnership(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function transferOwnership(address arg0) public {
        require(arg0 == (address(arg0)));
        require(address(owner / 0x01) == (address(msg.sender)), CustomError_118cdaa7());
        pendingOwner = (address(arg0) * 0x01) | (uint96(pendingOwner));
        emit OwnershipTransferStarted(address(owner / 0x01), address(arg0));
    }
    
    /// @custom:selector    0xd0e30db0
    /// @custom:signature   deposit() public payable
    function deposit() public payable {
        address var_b = address(this);
        require(address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).code.length);
        (bool success, bytes memory ret0) = address(0x4337084d9e255ff0702461cf8895ce9e3b5ff108).{ value: msg.value }Unresolved_b760faf9(var_b); // call
    }
}