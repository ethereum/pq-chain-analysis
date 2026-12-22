// Decompiled with heimdall 0.9.2.
// One address that runs this code: 0x4074ab30ec58f97bbb65dc16de42efeb9eba3b62
// Runtime code read at Ethereum mainnet block 26,660,000.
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
    uint256 public constant chainId = 1;
    
    mapping(bytes32 => bytes32) storage_map_a;
    uint256 public otherChainIds;
    address public owner;
    address store_g;
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_f;
    bytes32 store_d;
    
    event MessageSent(bytes32, uint64);
    event OwnershipTransferred(address, address);
    
    /// @custom:selector    0xf69f8151
    /// @custom:signature   receivedMessages(bytes32 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function receivedMessages(bytes32 arg0) public view returns (uint256) {
        uint256 var_b = arg0;
        return storage_map_a[var_b];
    }
    
    /// @custom:selector    0x5fa1ebd9
    /// @custom:signature   setGasUsage(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function setGasUsage(uint256 arg0, uint256 arg1) public {
        require(msg.sender == (address(owner)), "Ownable: caller is not the owner");
        uint256 var_e = arg0;
        storage_map_c[var_e] = arg1;
    }
    
    /// @custom:selector    0x1db2a314
    /// @custom:signature   setCommitmentLevel(uint8 arg0) public
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function setCommitmentLevel(uint8 arg0) public {
        require(arg0 == (bytes1(arg0)));
        require(msg.sender == (address(owner)), "Ownable: caller is not the owner");
        store_d = (uint248(store_d)) | (0x0100000000 * (bytes1(arg0)));
    }
    
    /// @custom:selector    0xf953cec7
    /// @custom:signature   Unresolved_f953cec7(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_f953cec7(uint256 arg0) public {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f))) > 0xffffffffffffffff));
        uint256 var_c = var_c + (uint248((0x20 + (0x1f + (arg0))) + 0x1f));
        var_g = 0x20;
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).Unresolved_c0fd8bde(var_g); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x60);
        require(!var_c.length > 0xffffffffffffffff);
        require(!((var_c + ret0.length) - (var_c + var_c.length)) < 0x0160);
        require(!((var_c + 0x0160) < var_c) | ((var_c + 0x0160) > 0xffffffffffffffff));
        require(var_j == (bytes1(var_j)));
        require(var_l == (uint32(var_l)));
    }
    
    /// @custom:selector    0x94012c49
    /// @custom:signature   setOtherChainIds(bytes32 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setOtherChainIds(bytes32 arg0) public {
        require(msg.sender == (address(owner)), "Ownable: caller is not the owner");
        otherChainIds = arg0;
    }
    
    /// @custom:selector    0x18b51308
    /// @custom:signature   getTransactionCost(uint256 arg0) public returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getTransactionCost(uint256 arg0) public returns (uint256) {
        uint256 var_a = arg0;
        uint256 var_d = arg0;
        (bool success, bytes memory ret0) = address(store_g).Unresolved_ca24994c(var_d); // staticcall
        uint256 var_f = var_f + (uint248(ret0.length + 0x1f));
        require(!((var_f + ret0.length) - var_f) < 0x20);
        return var_f.length;
    }
    
    /// @custom:selector    0xa87b8152
    /// @custom:signature   setGasOracle(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setGasOracle(address arg0) public {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(owner)), "Ownable: caller is not the owner");
        store_g = (address(arg0)) | (uint96(store_g));
    }
    
    /// @custom:selector    0xe12c9ca8
    /// @custom:signature   Unresolved_e12c9ca8(uint16 arg0) public payable
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    function Unresolved_e12c9ca8(uint16 arg0) public payable {
        require(arg0 == 0x01);
        require(arg0 < 0x20);
        require(0 - (bytes1(otherChainIds << 0xf8)));
        uint16 var_a = arg0;
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).messageFee(); // staticcall
        uint256 var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!((var_e + ret0.length) - var_e) < 0x20);
        var_e = 0x20 + (0x20 + var_e);
        uint32 var_i = uint32(store_d);
        (bool success, bytes memory ret0) = address(0x98f3c9e6e3face36baad05fe09d375ef1464288b).{ value: var_e.length }Unresolved_b19a437e(var_i); // call
        var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!(((var_e + ret0.length) - var_e) < 0x20), "WormholeMessenger: has message");
        require(var_e.length == (uint64(var_e.length)), "WormholeMessenger: has message");
        store_d = (uint32(store_d + 0x01)) | (uint224(store_d));
        var_a = (uint16(arg0)) | (uint240(keccak256(var_a)));
        require(!storage_map_f[var_a], "WormholeMessenger: has message");
        var_a = (uint16(arg0)) | (uint240(keccak256(var_a)));
        storage_map_f[var_a] = 0x01;
        emit MessageSent(uint16(arg0) | (uint240(keccak256(var_a))), uint64(var_e.length));
    }
    
    /// @custom:selector    0x1268cee8
    /// @custom:signature   withdrawGasTokens(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function withdrawGasTokens(uint256 arg0) public {
        require(msg.sender == (address(owner)), "Ownable: caller is not the owner");
        (bool success, bytes memory ret0) = address(msg.sender).transfer(arg0);
    }
    
    /// @custom:selector    0x36d6825a
    /// @custom:signature   gasUsage(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function gasUsage(uint256 arg0) public view returns (uint256) {
        uint256 var_b = arg0;
        return storage_map_a[var_b];
    }
    
    /// @custom:selector    0x82e3702d
    /// @custom:signature   sentMessages(bytes32 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function sentMessages(bytes32 arg0) public view returns (uint256) {
        uint256 var_b = arg0;
        return storage_map_a[var_b];
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   renounceOwnership() public
    function renounceOwnership() public {
        require(msg.sender == (address(owner)), "Ownable: caller is not the owner");
        owner = 0 | (uint96(owner));
        emit OwnershipTransferred(address(owner), 0);
    }
    
    /// @custom:selector    0x731061b7
    /// @custom:signature   registerWormholeMessenger(uint16 arg0, bytes32 arg1) public
    /// @param              arg0 ["uint16", "bytes2", "int16"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function registerWormholeMessenger(uint16 arg0, bytes32 arg1) public {
        require(arg0 == (uint16(arg0)));
        require(msg.sender == (address(owner)), "Ownable: caller is not the owner");
        uint16 var_e = uint16(arg0);
        storage_map_c[var_e] = arg1;
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   transferOwnership(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function transferOwnership(address arg0) public {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(owner)), "Ownable: caller is not the owner");
        require(address(arg0), "Ownable: new owner is the zero address");
        owner = (address(arg0)) | (uint96(owner));
        emit OwnershipTransferred(address(owner), address(arg0));
    }
}