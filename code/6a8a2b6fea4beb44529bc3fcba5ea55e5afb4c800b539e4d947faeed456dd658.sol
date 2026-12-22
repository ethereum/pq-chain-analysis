// Decompiled with heimdall 0.9.2.
// One address that runs this code: 0xf20d30d065551f66e0f27f2fc1bdfa8464f291b5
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
    mapping(bytes32 => bytes32) storage_map_a;
    address public unresolved_cef3af0f;
    bool public wormholeFinality;
    address public owner;
    bytes32 store_g;
    address public wormhole;
    mapping(bytes32 => bytes32) storage_map_d;
    
    error CustomError_00000000();
    event Initialized(uint8);
    event OwnershipTransferred(address, address);
    
    /// @custom:selector    0x2996bfea
    /// @custom:signature   Unresolved_2996bfea(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_2996bfea(uint256 arg0) public view returns (bytes memory) {
        uint256 var_b = arg0;
        require(bytes1(storage_map_a[var_b]));
        require(bytes1(storage_map_a[var_b]) - ((storage_map_a[var_b] >> 0x01) < 0x20));
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_d = var_d + (0x20 + (((0x1f + (storage_map_a[var_b] >> 0x01)) / 0x20) * 0x20));
        require(bytes1(storage_map_a[var_b]));
        require(bytes1(storage_map_a[var_b]) - ((storage_map_a[var_b] >> 0x01) < 0x20));
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!storage_map_a[var_b] >> 0x01);
        require(0x1f < (storage_map_a[var_b] >> 0x01));
        var_b = keccak256(var_b);
        require((0x20 + var_d) + (storage_map_a[var_b] >> 0x01) > (0x20 + (0x20 + var_d)));
        return abi.encodePacked(0x20, var_d.length);
    }
    
    /// @custom:selector    0x77543080
    /// @custom:signature   Unresolved_77543080(uint256 arg0) public view returns (uint16)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_77543080(uint256 arg0) public view returns (uint16) {
        uint256 var_b = arg0;
        return uint16(storage_map_a[var_b]);
    }
    
    /// @custom:selector    0x33e67012
    /// @custom:signature   disableChain(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function disableChain(uint256 arg0) public {
        require(msg.sender == (address(owner)), "Ownable: caller is not the owner");
        uint256 var_e = arg0;
        require(0 - (uint16(storage_map_d[var_e])), CustomError_948d7687());
        var_e = arg0;
        storage_map_d[var_e] = uint240(storage_map_d[var_e]);
        require(bytes1(storage_map_d[var_e]), CustomError_948d7687());
        require(bytes1(storage_map_d[var_e]) - ((storage_map_d[var_e] >> 0x01) < 0x20), CustomError_948d7687());
        var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_d[var_e] = 0;
        require(0x1f < (storage_map_d[var_e] >> 0x01), CustomError_948d7687());
        var_e = keccak256(var_e);
        require(!(keccak256(var_e) + ((0x1f + (storage_map_d[var_e] >> 0x01)) / 0x20) > keccak256(var_e)), CustomError_948d7687());
    }
    
    /// @custom:selector    0x92467b2b
    /// @custom:signature   Unresolved_92467b2b(uint256 arg0) public returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_92467b2b(uint256 arg0) public returns (bytes memory) {
        require(!arg0 > 0xffffffffffffffff);
        require(msg.sender == (address(unresolved_cef3af0f)), CustomError_0c24ddfd());
        (bool success, bytes memory ret0) = address(wormhole / 0x01).messageFee(); // staticcall
        var_a = var_a + (uint248(ret0.length + 0x1f));
        require(!((var_a + ret0.length) - var_a) < 0x20);
        return abi.encodePacked(address(var_a.length), var_j);
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   renounceOwnership() public
    function renounceOwnership() public {
        require(msg.sender == (address(owner)), "Ownable: caller is not the owner");
        owner = 0 | (uint96(owner));
        emit OwnershipTransferred(address(owner), 0);
    }
    
    /// @custom:selector    0x8129fc1c
    /// @custom:signature   initialize() public
    function initialize() public {
        require(!(!bytes1(store_g / 0x0100)), "Initializable: contract is not initializing");
        require(!(bytes1(store_g / 0x0100)), "Initializable: contract is not initializing");
        require(address(this).code.length, "Initializable: contract is not initializing");
        require(0x01 == (bytes1(store_g)), "Initializable: contract is not initializing");
        store_g = 0x01 | (uint248(store_g));
        require(!(!bytes1(store_g / 0x0100)), "Initializable: contract is not initializing");
        require(bytes1(store_g / 0x0100), "Initializable: contract is not initializing");
        require(bytes1(store_g / 0x0100), "Initializable: contract is not initializing");
        owner = (address(msg.sender)) | (uint96(owner));
        emit OwnershipTransferred(address(owner), address(msg.sender));
        require(!(!bytes1(store_g / 0x0100)), "Initializable: contract is not initializing");
        store_g = uint248(store_g);
        emit Initialized(0x01);
        store_g = 0x0100 | (uint248(store_g));
        require(bytes1(store_g / 0x0100), "Initializable: contract is not initializing");
        require(bytes1(store_g / 0x0100), "Initializable: contract is not initializing");
        require(!(bytes1(store_g / 0x0100)), "Initializable: contract is already initialized");
    }
    
    /// @custom:selector    0xf90cc436
    /// @custom:signature   Unresolved_f90cc436(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_f90cc436(uint256 arg0, uint256 arg1) public {
        require(!arg0 > 0xffffffffffffffff);
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        require(msg.sender == (address(unresolved_cef3af0f)), CustomError_0c24ddfd());
        var_b = 0x20;
        (bool success, bytes memory ret0) = address(wormhole).Unresolved_c0fd8bde(var_b); // staticcall
        uint256 var_f = var_f + (uint248(ret0.length + 0x1f));
        require(!((var_f + ret0.length) - var_f) < 0x60);
        require(!var_f.length > 0xffffffffffffffff);
        require(!((var_f + ret0.length) - (var_f + var_f.length)) < 0x0160);
        require(!((var_f + 0x0160) < var_f) | ((var_f + 0x0160) > 0xffffffffffffffff));
        require(var_i == (bytes1(var_i)));
        require(var_k == (uint32(var_k)));
    }
    
    /// @custom:selector    0x6384255b
    /// @custom:signature   Unresolved_6384255b(address arg0, bool arg1) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_6384255b(address arg0, bool arg1) public pure {
        require(arg0 == (address(arg0)));
        require(arg1 == (bytes1(arg1)));
    }
    
    /// @custom:selector    0x0edbe346
    /// @custom:signature   Unresolved_0edbe346(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_0edbe346(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public view {
        require(!arg0 > 0xffffffffffffffff);
        require(msg.sender == (address(unresolved_cef3af0f)), CustomError_0c24ddfd());
        require(!(arg0 + (arg0 + 0x20)) > 0xffffffffffffffff);
        require(!(arg0 + (arg0 + 0x80)) > 0xffffffffffffffff);
        require(!(arg0 + (arg0 + 0xa0)) > 0xffffffffffffffff);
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
    
    /// @custom:selector    0x42bf8891
    /// @custom:signature   Unresolved_42bf8891(uint256 arg0, uint16 arg1, uint256 arg2) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint16", "bytes2", "int16"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_42bf8891(uint256 arg0, uint16 arg1, uint256 arg2) public {
        require(arg1 == (uint16(arg1)));
        require(!arg2 > 0xffffffffffffffff);
        require(!(arg2) > 0xffffffffffffffff);
        require(msg.sender == (address(owner)), "Ownable: caller is not the owner");
        uint256 var_e = arg0;
        require(!(uint16(storage_map_d[var_e])), CustomError_948d7687());
        require(!(arg2) > 0xffffffffffffffff);
        var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(bytes1(storage_map_d[var_e]));
        require(bytes1(storage_map_d[var_e]) - ((storage_map_d[var_e] >> 0x01) < 0x20));
        var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(storage_map_d[var_e] >> 0x01) > 0x1f);
        var_e = keccak256(var_e);
        require(!(arg2) < 0x20);
        require(!(keccak256(var_e) + ((arg2 + 0x1f) >> 0x05)) < (keccak256(var_e) + (((storage_map_d[var_e] >> 0x01) + 0x1f) >> 0x05)));
        require((arg2 > 0x1f) == 0x01);
        var_e = keccak256(var_e);
        require(!0 < (uint248(arg2)));
        require(!(uint248(arg2)) < (arg2));
        storage_map_d[var_e] = ((arg2 + 0x20) + 0) & (~(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff >> (bytes1(arg2 << 0x03))));
        storage_map_d[var_e] = (arg2 << 0x01) + 0x01;
        var_e = arg0;
        storage_map_d[var_e] = (uint16(arg1)) | (uint240(storage_map_d[var_e]));
        storage_map_d[var_e] = (arg2 << 0x01) + 0x01;
        var_e = arg0;
        storage_map_d[var_e] = (uint16(arg1)) | (uint240(storage_map_d[var_e]));
        require(!arg2);
        storage_map_d[var_e] = (arg2 << 0x01) | (~(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff >> (arg2 << 0x03)) & (0 + (arg2 + 0x20)));
        var_e = arg0;
        storage_map_d[var_e] = (uint16(arg1)) | (uint240(storage_map_d[var_e]));
        storage_map_d[var_e] = (arg2 << 0x01) | (~(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff >> (arg2 << 0x03)) & (0));
        var_e = arg0;
        storage_map_d[var_e] = (uint16(arg1)) | (uint240(storage_map_d[var_e]));
    }
}