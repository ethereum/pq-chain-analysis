// heimdall 0.9.2 (decompile), runtime code of 0xd4321a6f1eba99ac0e844cdff4c973e2969af1ff, read at block 26,680,000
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
    uint256 public constant relayer = 942806925393215177813265975270145885508109991998;
    uint256 public constant CLAIM_TYPEHASH = 23695360570012343051579149603386632245862268269285725913371340451695767621609;
    
    address public owner;
    uint256 public fopwCDKKK;
    uint256 store_b;
    address public treasury;
    mapping(bytes32 => bytes32) storage_map_c;
    bytes32 store_f;
    bytes32 store_d;
    
    event TreasuryUpdated(address, address);
    event TokensUpdated(uint256);
    event OwnerUpdated(address, address);
    event Claimed(address, uint256, uint256);
    
    /// @custom:selector    0x13af4035
    /// @custom:signature   setOwner(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setOwner(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(!(address(owner) == msg.sender), "not owner");
        require(!(address(arg0)), "zero");
        emit OwnerUpdated(address(owner), address(arg0));
        owner = (uint96(owner)) | (address(arg0));
    }
    
    /// @custom:selector    0x625adaf2
    /// @custom:signature   Unresolved_625adaf2(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_625adaf2(uint256 arg0, address arg1) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(!(arg0 + 0x23) < msg.data.length);
        require(arg0 > 0xffffffffffffffff);
        require(((arg0 + (arg0 << 0x05)) + 0x24) > msg.data.length, "not owner");
        require(!(msg.sender == (address(owner))), "not owner");
        require(arg0 > 0x010000000000000000);
        store_b = (arg0);
        require(arg0 < store_b);
        require((0x405787fa12a823e0f2b7631cc41b3ba8828b3321ca811111fa75cd3aa3bb5ace + (arg0)) < (0x405787fa12a823e0f2b7631cc41b3ba8828b3321ca811111fa75cd3aa3bb5ace + store_b));
        require(0 < (arg0));
        require(msg.data[0x24 + arg0] - (address(msg.data[0x24 + arg0])));
        emit TokensUpdated(arg0);
    }
    
    /// @custom:selector    0x7ecebe00
    /// @custom:signature   nonces(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function nonces(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_c[var_a];
    }
    
    /// @custom:selector    0x4f64b2be
    /// @custom:signature   tokens(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function tokens(uint256 arg0) public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(!arg0 < store_b);
        require(!arg0 < store_b);
        return address(store_d >> 0);
    }
    
    /// @custom:selector    0xf55778e5
    /// @custom:signature   digestOf(address arg0, uint256 arg1, uint256 arg2) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function digestOf(address arg0, uint256 arg1, uint256 arg2) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 - (address(arg0)));
        require(((var_f + 0xa0) > 0xffffffffffffffff) | ((var_f + 0xa0) < var_f));
        uint256 var_f = var_f + 0xa0;
        require(((var_f + 0x80) > 0xffffffffffffffff) | ((var_f + 0x80) < var_f));
        return keccak256(var_l);
    }
    
    /// @custom:selector    0x849f9061
    /// @custom:signature   Unresolved_849f9061(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_849f9061(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (address) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x80);
        require(arg0 - (address(arg0)));
        require(arg3 > 0xffffffffffffffff);
        require(!(arg3 + 0x23) < msg.data.length);
        require(arg3 > 0xffffffffffffffff);
        require(((arg3 + (arg3)) + 0x24) > msg.data.length);
        require(0x20 > (arg3));
        require(0x40 > (arg3));
        require(!0x40 < (arg3));
        require(((var_f + 0xa0) > 0xffffffffffffffff) | ((var_f + 0xa0) < var_f));
        uint256 var_f = var_f + 0xa0;
        require(((var_f + 0x80) > 0xffffffffffffffff) | ((var_f + 0x80) < var_f));
        address var_g = ecrecover(keccak256(var_l), (msg.data[(0x24 + arg3) + 0x40]) >> 0xf8, msg.data[0x24 + arg3], msg.data[(0x24 + arg3) + 0x20]);
        require(!var_r);
        return address(var_g);
    }
    
    /// @custom:selector    0x2ada8a32
    /// @custom:signature   Unresolved_2ada8a32(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_2ada8a32(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x80);
        require(arg0 - (address(arg0)));
        require(arg3 > 0xffffffffffffffff);
        require(!(arg3 + 0x23) < msg.data.length);
        require(arg3 > 0xffffffffffffffff);
        require(((arg3 + (arg3)) + 0x24) > msg.data.length);
        require(!0xa524ecb8ca2592ac3ed9a562fd467c02e09e003e == msg.sender);
        require(!0xa524ecb8ca2592ac3ed9a562fd467c02e09e003e == msg.sender);
        require(!address(arg0));
        require(arg3 - 0x41);
        require(block.timestamp > arg2);
        address var_a = address(arg0);
        var_b = 0x03;
        require(storage_map_c[var_a] > (storage_map_c[var_a] + 0x01));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(arg1 - (storage_map_c[var_a] + 0x01));
        require(0x20 > (arg3));
        require(0x40 > (arg3));
        require(!0x40 < (arg3));
        require(((var_i + 0xa0) > 0xffffffffffffffff) | ((var_i + 0xa0) < var_i));
        uint256 var_i = var_i + 0xa0;
        require(((var_i + 0x80) > 0xffffffffffffffff) | ((var_i + 0x80) < var_i));
        var_i = var_i + 0x80;
        address var_a = ecrecover(keccak256(var_m), (msg.data[(0x24 + arg3) + 0x40]) >> 0xf8, msg.data[0x24 + arg3], msg.data[(0x24 + arg3) + 0x20]);
        require(!var_b);
        require(address(var_a) - (address(arg0)), "bad sig");
        var_a = address(arg0);
        storage_map_c[var_a] = arg1;
        require(!0 < store_b);
        require(!0 < store_b);
        address var_s = address(arg0);
        (bool success, bytes memory ret0) = address(store_f >> 0).balanceOf(var_s); // staticcall
        var_s = address(arg0);
        address var_t = address(this);
        (bool success, bytes memory ret0) = address(store_f >> 0).allowance(var_s, var_t); // staticcall
        require(!0 < 0);
        require(0);
        require(!0 < store_b);
        require(0x20 > ret0.length);
        require(((var_i + 0x20) > 0xffffffffffffffff) | ((var_i + 0x20) < var_i));
        var_i = var_i + 0x20;
        require(((var_i + 0x20) - var_i) < 0x20);
        if (var_i.length) {
            require(var_i.length);
            require(!0 < store_b);
        }
        emit Claimed(address(arg0), arg1, 0);
        require(!(msg.sender == (address(owner))), "not relayer");
    }
    
    /// @custom:selector    0xf0f44260
    /// @custom:signature   setTreasury(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setTreasury(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(!(msg.sender == (address(owner))), "not owner");
        require(!(address(arg0)), "zero");
        emit TreasuryUpdated(address(treasury), address(arg0));
        treasury = (uint96(treasury)) | (address(arg0));
    }
}