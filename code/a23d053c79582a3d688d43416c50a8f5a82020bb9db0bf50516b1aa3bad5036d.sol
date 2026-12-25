// heimdall 0.9.2 (decompile), runtime code of 0x93a3c8e13b543b3561e5fdbb00f436ec9799619a, read at block 26,690,000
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
    uint256 public constant entryPoint = 383729706848401342124629491441490834404733931529;
    uint256 public constant signer = 23951996292987574020562169895239695456911969071;
    
    address public pendingOwner;
    address public owner;
    
    error NotFromEntryPoint(address, address, address);
    event OwnershipTransferStarted(address, address);
    event OwnershipTransferred(address, address);
    
    /// @custom:selector    0xc399ec88
    /// @custom:signature   getDeposit() public payable returns (uint256)
    function getDeposit() public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        address var_b = address(this);
        (bool success, bytes memory ret0) = address(0x433709009b8330fda32311df1c2afa402ed8d009).Unresolved_70a08231(var_b); // staticcall
        return 0;
        require(0x20 > ret0.length);
        require(((var_c + 0x20) > 0xffffffffffffffff) | ((var_c + 0x20) < var_c));
        uint256 var_c = var_c + 0x20;
        require(((var_c + 0x20) - var_c) < 0x20);
        return var_c.length;
    }
    
    /// @custom:selector    0x0396cb60
    /// @custom:signature   addStake(uint32 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function addStake(uint32 arg0) public payable returns (uint256) {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint32(arg0)));
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        require(!address(0x433709009b8330fda32311df1c2afa402ed8d009).code.length);
        uint32 var_d = uint32(arg0);
        (bool success, bytes memory ret0) = address(0x433709009b8330fda32311df1c2afa402ed8d009).{ value: msg.value }Unresolved_0396cb60(var_d); // call
        return ;
        require(((var_e + 0) > 0xffffffffffffffff) | ((var_e + 0) < var_e));
    }
    
    /// @custom:selector    0x52b7512c
    /// @custom:signature   Unresolved_52b7512c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_52b7512c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0120);
        require(msg.sender - 0x433709009b8330fda32311df1c2afa402ed8d009);
        require(arg0 + (msg.data[arg0 + 0xe4]) > 0xffffffffffffffff);
        require(0x3a > (arg0 + (msg.data[arg0 + 0xe4])));
        require(arg0 + (msg.data[arg0 + 0xe4]) > 0xffffffffffffffff);
        require(0x40 > (arg0 + (msg.data[arg0 + 0xe4])));
        require(arg0 + (msg.data[arg0 + 0xe4]) > 0xffffffffffffffff);
        require(0x40 > (arg0 + (msg.data[arg0 + 0xe4])));
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc0 + (arg0 + (msg.data[arg0 + 0xe4]))) - 0x41);
        require(arg0 - (address(arg0)));
        require(arg0 + (arg0 + 0x40) > 0xffffffffffffffff);
        require(arg0 + (arg0 + 0x40) > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg0 + (arg0 + 0x40) + 0x1f)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg0 + (arg0 + 0x40) + 0x1f)) + 0x1f))) < var_c));
        uint256 var_c = var_c + (uint248((0x20 + (arg0 + (arg0 + 0x40) + 0x1f)) + 0x1f));
        require(arg0 + (arg0 + 0x60) > 0xffffffffffffffff);
        require(arg0 + (arg0 + 0x60) > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg0 + (arg0 + 0x60) + 0x1f)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg0 + (arg0 + 0x60) + 0x1f)) + 0x1f))) < var_c));
    }
    
    /// @custom:selector    0x7c627b21
    /// @custom:signature   Unresolved_7c627b21(uint256 arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_7c627b21(uint256 arg0, uint256 arg1) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(!arg0 < 0x03);
        require(arg1 > 0xffffffffffffffff);
        require(!(arg1 + 0x23) < msg.data.length);
        require(arg1 > 0xffffffffffffffff);
        require((0x24 + (arg1 + (arg1))) > msg.data.length, CustomError_fe34a6d3());
        require(msg.sender - 0x433709009b8330fda32311df1c2afa402ed8d009, CustomError_fe34a6d3());
        return ;
    }
    
    /// @custom:selector    0x205c2878
    /// @custom:signature   withdrawTo(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function withdrawTo(address arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        require(!address(0x433709009b8330fda32311df1c2afa402ed8d009).code.length);
        address var_d = address(arg0);
        (bool success, bytes memory ret0) = address(0x433709009b8330fda32311df1c2afa402ed8d009).Unresolved_205c2878(var_d); // call
        return ;
        require(((var_f + 0) > 0xffffffffffffffff) | ((var_f + 0) < var_f));
        require(0);
        return ;
    }
    
    /// @custom:selector    0x5829c5f5
    /// @custom:signature   Unresolved_5829c5f5(uint256 arg0, uint48 arg1, uint48 arg2, uint256 arg3) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint48", "bytes6", "int48"]
    /// @param              arg2 ["uint48", "bytes6", "int48"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_5829c5f5(uint256 arg0, uint48 arg1, uint48 arg2, uint256 arg3) public pure {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0120);
        require(arg1 - (uint48(arg1)));
        require(arg2 - (uint48(arg2)));
        require(arg0 - (address(arg0)));
        require(arg0 + (arg0 + 0x40) > 0xffffffffffffffff);
        require(arg0 + (arg0 + 0x40) > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg0 + (arg0 + 0x40) + 0x1f)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg0 + (arg0 + 0x40) + 0x1f)) + 0x1f))) < var_c));
        uint256 var_c = var_c + (uint248((0x20 + (arg0 + (arg0 + 0x40) + 0x1f)) + 0x1f));
        require(arg0 + (arg0 + 0x60) > 0xffffffffffffffff);
        require(arg0 + (arg0 + 0x60) > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg0 + (arg0 + 0x60) + 0x1f)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + (arg0 + (arg0 + 0x60) + 0x1f)) + 0x1f))) < var_c));
    }
    
    /// @custom:selector    0xbb9fe6bf
    /// @custom:signature   unlockStake() public payable returns (uint256)
    function unlockStake() public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        require(!address(0x433709009b8330fda32311df1c2afa402ed8d009).code.length);
        (bool success, bytes memory ret0) = address(0x433709009b8330fda32311df1c2afa402ed8d009).unlockStake(); // call
        return ;
        require(((var_d + 0) > 0xffffffffffffffff) | ((var_d + 0) < var_d));
        require(0);
        return ;
    }
    
    /// @custom:selector    0xc23a5cea
    /// @custom:signature   withdrawStake(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function withdrawStake(address arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        require(!address(0x433709009b8330fda32311df1c2afa402ed8d009).code.length);
        address var_d = address(arg0);
        (bool success, bytes memory ret0) = address(0x433709009b8330fda32311df1c2afa402ed8d009).Unresolved_c23a5cea(var_d); // call
        return ;
        require(((var_e + 0) > 0xffffffffffffffff) | ((var_e + 0) < var_e));
        require(0);
        return ;
    }
    
    /// @custom:selector    0x79ba5097
    /// @custom:signature   acceptOwnership() public payable returns (uint256)
    function acceptOwnership() public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        require(address(pendingOwner) - msg.sender, CustomError_118cdaa7());
        address var_b = msg.sender;
        pendingOwner = uint96(pendingOwner);
        owner = var_b | (uint96(owner));
        emit OwnershipTransferred(address(owner), msg.sender);
        return ;
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   renounceOwnership() public payable returns (uint256)
    function renounceOwnership() public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        pendingOwner = uint96(pendingOwner);
        owner = uint96(owner);
        emit OwnershipTransferred(address(owner), 0);
        return ;
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   transferOwnership(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function transferOwnership(address arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        pendingOwner = (address(arg0)) | (uint96(pendingOwner));
        emit OwnershipTransferStarted(address(owner), address(arg0));
        return ;
    }
    
    /// @custom:selector    0xd0e30db0
    /// @custom:signature   deposit() public payable returns (uint256)
    function deposit() public payable returns (uint256) {
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        require(!address(0x433709009b8330fda32311df1c2afa402ed8d009).code.length);
        address var_b = address(this);
        (bool success, bytes memory ret0) = address(0x433709009b8330fda32311df1c2afa402ed8d009).{ value: msg.value }Unresolved_b760faf9(var_b); // call
        return ;
        require(((var_c + 0) > 0xffffffffffffffff) | ((var_c + 0) < var_c));
        require(0);
        return ;
    }
}