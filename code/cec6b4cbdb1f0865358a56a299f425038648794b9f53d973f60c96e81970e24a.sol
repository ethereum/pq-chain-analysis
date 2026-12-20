// heimdall 0.9.2 (decompile), runtime code of 0xc79df9d5b229fef82d07bc06ff2a514f194ee022, read at block 26,660,000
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
    mapping(bytes32 => bytes32) storage_map_b;
    mapping(bytes32 => bytes32) storage_map_a;
    
    error NotInitialized(address);
    
    /// @custom:selector    0xe6f68b9f
    /// @custom:signature   weightedStorage(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function weightedStorage(address arg0) public view returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return abi.encodePacked(uint24(storage_map_a[var_a]), uint24(storage_map_a[var_a] >> 0x18), uint48(storage_map_a[var_a] >> 0x30), storage_map_a[var_a] >> 0x60);
    }
    
    /// @custom:selector    0x97003203
    /// @custom:signature   Unresolved_97003203(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint48)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_97003203(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public payable returns (uint48) {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 > 0xffffffffffffffff);
        require(((msg.data.length - arg0) + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0120);
        require(arg0 - (address(arg0)));
        require(arg0 + (arg0 + 0x60) > 0xffffffffffffffff);
        require(((var_h + (uint248((((var_h + (arg0 + (arg0 + 0x60) + 0x1f)) - var_h) + 0xa0) + 0x1f))) > 0xffffffffffffffff) | ((var_h + (uint248((((var_h + (arg0 + (arg0 + 0x60) + 0x1f)) - var_h) + 0xa0) + 0x1f))) < var_h));
        uint256 var_h = var_h + (uint248((((var_h + (arg0 + (arg0 + 0x60) + 0x1f)) - var_h) + 0xa0) + 0x1f));
        address var_i = msg.sender;
        require(!uint24(storage_map_b[var_i] >> 0x18));
        var_i = address(msg.sender);
        require(!address(storage_map_b[var_i] >> 0x60));
        var_i = address(storage_map_b[var_i] >> 0x60);
        var_i = address(msg.sender);
        require(!(bytes1(storage_map_b[var_i])) < 0x02);
        var_i = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(0x01 == (bytes1(storage_map_b[var_i])));
        var_i = address(msg.sender);
        require(0 > (0 + (uint24(storage_map_b[var_i]))));
        var_i = address(msg.sender);
        require(!(bytes1(storage_map_b[var_i])) < 0x04);
        var_i = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(0x02 - (bytes1(storage_map_b[var_i])));
        require(!(bytes1(storage_map_b[var_i])) < 0x04);
        var_i = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!bytes1(storage_map_b[var_i]));
        require(bytes1(storage_map_b[var_i]));
        require(!(bytes1(storage_map_b[var_i])) == 0x01);
        require(bytes1(storage_map_b[var_i]) == 0x01);
        storage_map_b[var_i] = 0x03 | (uint248(storage_map_b[var_i]));
        return uint48((0x03 | (uint248(storage_map_b[var_i]))) << 0xc8);
        return 0x01;
        require(uint48(storage_map_b[var_i] >> 0x30));
        return 0x01;
        require(arg0 + (arg0 + 0x0100) > 0xffffffffffffffff);
        require(!(arg0 + (arg0 + 0x0100)) / 0x41);
        require(((arg0 + (arg0 + 0x0100) / 0x41) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > (arg0 + (arg0 + 0x0100) / 0x41));
        require(0 < ((arg0 + (arg0 + 0x0100) / 0x41) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff));
        require(!0 < ((arg0 + (arg0 + 0x0100) / 0x41) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff));
        require((arg0 + (arg0 + 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffbf) > (arg0 + (arg0 + 0x0100)));
        require((arg0 + (arg0 + 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffbf) > (arg0 + (arg0 + 0x0100)));
        require(arg0 + (arg0 + 0x0100) > (arg0 + (arg0 + 0x0100)));
        require(arg0 + (arg0 + 0x0100) - (arg0 + (arg0 + 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffbf) > 0xffffffffffffffff, CustomError_8baa579f());
        require(((var_h + (uint248((0x20 + (arg0 + (arg0 + 0x0100) - (arg0 + (arg0 + 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffbf) + 0x1f)) + 0x1f))) > 0xffffffffffffffff) | ((var_h + (uint248((0x20 + (arg0 + (arg0 + 0x0100) - (arg0 + (arg0 + 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffbf) + 0x1f)) + 0x1f))) < var_h), CustomError_8baa579f());
        var_j = 0x41;
        var_h = var_h + (uint248((0x20 + (arg0 + (arg0 + 0x0100) - (arg0 + (arg0 + 0x0100) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffbf) + 0x1f)) + 0x1f));
        var_k = msg.data[115792089237316195423570985008687907853269984665640564039457584007913129639907:115792089237316195423570985008687907853269984665640564039457584007913129639935];
        require(0x40 == var_h.length, CustomError_8baa579f());
        var_h = var_h;
        require(ret0.length, CustomError_8baa579f());
        var_l = 0x03;
        var_i = address(var_l.length);
        var_i = msg.sender;
        require(!(bytes1(storage_map_b[var_i]) < 0x02), CustomError_8baa579f());
        var_i = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(bytes1(storage_map_b[var_i])), CustomError_8baa579f());
        storage_map_b[var_i] = (uint248(storage_map_b[var_i])) | 0x03;
        require(0, CustomError_8baa579f());
        return 0;
        return 0x01;
        require(0x41 == var_h.length, CustomError_8baa579f());
        require(((var_h + 0x60) > 0xffffffffffffffff) | ((var_h + 0x60) < var_h));
        var_h = var_h + 0x60;
        require(!(block.chainid == 0x01) & (address(this) == 0xc79df9d5b229fef82d07bc06ff2a514f194ee022));
        require(0 | (0x41 == 0));
        require(0 > 0x01);
        require(0x01 | (0x41 == 0x41));
        require(0 > 0x41);
        require(0x41 > (arg0 + (arg0 + 0x0100)), CustomError_8baa579f());
        require(0x41 > 0xffffffffffffffff, CustomError_8baa579f());
        require(((var_h + 0x80) > 0xffffffffffffffff) | ((var_h + 0x80) < var_h), CustomError_8baa579f());
        var_h = var_h + 0x80;
        var_k = msg.data[36:101];
        require(0x40 == var_h.length, CustomError_8baa579f());
        var_h = var_h;
        require(ret0.length, CustomError_8baa579f());
        var_l = 0x03;
        var_i = address(var_l.length);
        var_i = msg.sender;
        require(!(bytes1(storage_map_b[var_i]) < 0x02), CustomError_8baa579f());
        var_i = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(bytes1(storage_map_b[var_i]), CustomError_8baa579f());
        require(0 == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, CustomError_8baa579f());
        require(0x41 == var_h.length, CustomError_8baa579f());
        require(0 | (0x41 == 0));
        require(0 > 0x01);
        require(0x01 | (0x41 == 0x41));
        require(0 > 0x41);
        require(0x41 > (arg0 + (arg0 + 0x0100)), CustomError_8baa579f());
        require(0x41 > 0xffffffffffffffff, CustomError_8baa579f());
        require(((var_h + 0x80) > 0xffffffffffffffff) | ((var_h + 0x80) < var_h), CustomError_8baa579f());
        var_h = var_h + 0x80;
        var_k = msg.data[36:101];
        require(0x40 == var_h.length, CustomError_8baa579f());
        var_h = var_h;
        require(ret0.length, CustomError_8baa579f());
        require(0x41 == var_h.length, CustomError_8baa579f());
        return 0x01;
    }
    
    /// @custom:selector    0x8a91b0e3
    /// @custom:signature   Unresolved_8a91b0e3(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_8a91b0e3(uint256 arg0) public payable returns (uint256) {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        address var_a = msg.sender;
        require(!(uint24(storage_map_a[var_a])), CustomError_f91bd6f1());
        var_a = msg.sender;
        require(address(storage_map_a[var_a] >> 0x60) == 0xffffffffffffffffffffffffffffffffffffffff, CustomError_f91bd6f1());
        var_a = msg.sender;
        storage_map_a[var_a] = 0;
        return ;
    }
    
    /// @custom:selector    0xfb6f93f9
    /// @custom:signature   veto(bytes32 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function veto(bytes32 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, "Proposal not ongoing");
        var_a = address(msg.sender);
        require(!(bytes1(storage_map_a[var_a]) < 0x04), "Proposal not ongoing");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(!bytes1(storage_map_a[var_a])), "Proposal not ongoing");
        require(!(bytes1(storage_map_a[var_a]) == 0x01), "Proposal not ongoing");
        storage_map_a[var_a] = 0x02 | (uint248(storage_map_a[var_a]));
        require(!(!bytes1(storage_map_a[var_a])), "Proposal not ongoing");
        storage_map_a[var_a] = 0x02 | (uint248(storage_map_a[var_a]));
    }
    
    /// @custom:selector    0xf551e2ee
    /// @custom:signature   Unresolved_f551e2ee(address arg0, uint256 arg1, uint256 arg2) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_f551e2ee(address arg0, uint256 arg1, uint256 arg2) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 - (address(arg0)));
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        address var_a = msg.sender;
        require(!uint24(storage_map_a[var_a] >> 0x18));
        require(!(arg2) / 0x41);
        require(0 < (arg2 / 0x41));
        require(0 | (0x41 == 0));
        require(0 > 0x01);
        require(0x01 | (0x41 == 0x41));
        require(0 > 0x41);
        require(0x41 > (arg2), CustomError_8baa579f());
        require(0x41 > 0xffffffffffffffff, CustomError_8baa579f());
        require(((var_d + 0x80) > 0xffffffffffffffff) | ((var_d + 0x80) < var_d), CustomError_8baa579f());
        uint256 var_d = var_d + 0x80;
        var_f = msg.data[36:101];
        require(0x40 == var_d.length, CustomError_8baa579f());
        var_b = (var_h >> 0xff) + 0x1b;
        var_d = var_d;
        require(ret0.length, CustomError_8baa579f());
        var_a = msg.sender;
        var_b = keccak256(var_a);
        require(0 > (0 + (uint24(storage_map_a[var_a]))), CustomError_8baa579f());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!((0 + (uint24(storage_map_a[var_a]))) < (uint24(storage_map_a[var_a] >> 0x18))), CustomError_8baa579f());
        require(!(0xffffffffffffffffffffffffffffffffffffffff > (address(var_b.length))), CustomError_8baa579f());
        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
        return 0x1626ba7e00000000000000000000000000000000000000000000000000000000;
        require(0x41 == var_d.length, CustomError_8baa579f());
        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
        return 0xffffffff00000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0xecd05961
    /// @custom:signature   isModuleType(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function isModuleType(uint256 arg0) public pure returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        return arg0 == 0x01;
    }
    
    /// @custom:selector    0x6d61fe70
    /// @custom:signature   Unresolved_6d61fe70(uint256 arg0, uint256 arg1, address arg2) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_6d61fe70(uint256 arg0, uint256 arg1, address arg2) public pure {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(((0x04 + arg0) + 0x20) + (arg0) - ((0x04 + arg0) + 0x20) < 0x80);
        require((arg0 + 0x20) > 0xffffffffffffffff);
        require(!(((0x04 + arg0) + 0x20) + (arg0 + 0x20) + 0x1f) < (((0x04 + arg0) + 0x20) + (arg0)));
        require((arg0 + 0x20) + (arg0 + 0x20) > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + ((arg0 + 0x20) + (arg0 + 0x20) << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_c + (uint248((0x20 + ((arg0 + 0x20) + (arg0 + 0x20) << 0x05)) + 0x1f))) < var_c));
        require((((0x04 + arg0) + 0x20) + (arg0 + 0x20) + 0x20) + ((arg0 + 0x20) + (arg0 + 0x20) << 0x05) > (((0x04 + arg0) + 0x20) + (arg0)));
        require((((0x04 + arg0) + 0x20) + (arg0 + 0x20) + 0x20) < ((((0x04 + arg0) + 0x20) + (arg0 + 0x20) + 0x20) + ((arg0 + 0x20) + (arg0 + 0x20) << 0x05)));
        require(((arg0 + 0x20) + (arg0 + 0x20) + 0x20) - (address((arg0 + 0x20) + (arg0 + 0x20) + 0x20)));
        require(((arg0 + 0x20) + 0x20) > 0xffffffffffffffff);
        require(!(((0x04 + arg0) + 0x20) + ((arg0 + 0x20) + 0x20) + 0x1f) < (((0x04 + arg0) + 0x20) + (arg0)));
    }
    
    /// @custom:selector    0x4f1169a8
    /// @custom:signature   guardian(address arg0, address arg1) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function guardian(address arg0, address arg1) public view returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        var_a = address(arg1);
        return abi.encodePacked(uint24(storage_map_a[var_a]), address(storage_map_a[var_a] >> 0x18));
    }
    
    /// @custom:selector    0x98c867ca
    /// @custom:signature   renew(address[] arg0, uint24[] arg1, uint24 arg2, uint48 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint24", "bytes3", "int24"]
    /// @param              arg3 ["uint48", "bytes6", "int48"]
    function renew(address[] arg0, uint24[] arg1, uint24 arg2, uint48 arg3) public payable {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg2 - (uint24(arg2)));
        require(arg3 - (uint48(arg3)));
        address var_a = msg.sender;
        require(!(uint24(storage_map_a[var_a])), "Length mismatch");
        var_a = msg.sender;
        require(address(storage_map_a[var_a] >> 0x60) == 0xffffffffffffffffffffffffffffffffffffffff, "Length mismatch");
        var_a = msg.sender;
        storage_map_a[var_a] = 0;
        require(!(arg0 == (arg1)), "Length mismatch");
        var_a = msg.sender;
        storage_map_a[var_a] = (uint96(storage_map_a[var_a])) | 0xffffffffffffffffffffffffffffffffffffffff000000000000000000000000;
        require(arg0 > 0xffffffffffffffff);
        require(((var_h + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) > 0xffffffffffffffff) | ((var_h + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) < var_h));
        require(((0x04 + arg0) + 0x20) < (((0x04 + arg0) + 0x20) + (arg0 << 0x05)));
        require((arg0 + 0x20) - (address(arg0 + 0x20)));
    }
    
    /// @custom:selector    0x9469d148
    /// @custom:signature   proposalStatus(bytes32 arg0, address arg1) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function proposalStatus(bytes32 arg0, address arg1) public view returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 - (address(arg1)));
        var_a = address(arg1);
        require(!(bytes1(storage_map_a[var_a])) < 0x04);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        return abi.encodePacked(bytes1(storage_map_a[var_a]), uint48(storage_map_a[var_a] >> 0x08));
    }
    
    /// @custom:selector    0xb2e2c99b
    /// @custom:signature   approve(bytes32 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function approve(bytes32 arg0, address arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 - (address(arg1)));
        var_a = address(arg1);
        require(!(uint24(storage_map_a[var_a])), "Proposal not ongoing");
        var_a = address(arg1);
        require(!(uint24(storage_map_a[var_a] >> 0x18)), "Proposal not ongoing");
        var_a = address(arg1);
        require(!(bytes1(storage_map_a[var_a]) < 0x04), "Proposal not ongoing");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(!bytes1(storage_map_a[var_a])), "Proposal not ongoing");
        var_a = msg.sender;
        var_a = address(arg1);
        require(!(bytes1(storage_map_a[var_a]) < 0x02), "Already voted");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(!bytes1(storage_map_a[var_a])), "Already voted");
        storage_map_a[var_a] = 0x01 | (uint248(storage_map_a[var_a]));
        var_a = address(arg1);
        require(!(address(storage_map_a[var_a] >> 0x60)), "Kernel not enabled");
        var_a = address(storage_map_a[var_a] >> 0x60);
        var_a = address(arg1);
        require(!(bytes1(storage_map_a[var_a]) < 0x02), "Kernel not enabled");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(0x01 == (bytes1(storage_map_a[var_a])), "Kernel not enabled");
        var_a = address(arg1);
        require(0 > (0 + (uint24(storage_map_a[var_a]))), "Kernel not enabled");
        var_a = address(arg1);
        require(!(bytes1(storage_map_a[var_a]) < 0x04), "Kernel not enabled");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(0x02 - (bytes1(storage_map_a[var_a])), "Kernel not enabled");
        require(0, "Kernel not enabled");
        require(!(0 < (uint24(storage_map_a[var_a] >> 0x18))), "Kernel not enabled");
    }
    
    /// @custom:selector    0x8025aa49
    /// @custom:signature   Unresolved_8025aa49(uint256 arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_8025aa49(uint256 arg0, address arg1, uint256 arg2) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg1 - (address(arg1)));
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        address var_a = address(arg1);
        require(!(uint24(storage_map_a[var_a] >> 0x18)), "Proposal not ongoing");
        var_a = address(arg1);
        require(!(bytes1(storage_map_a[var_a]) < 0x04), "Proposal not ongoing");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(!bytes1(storage_map_a[var_a])), "Proposal not ongoing");
        require(0 < (arg2 / 0x41));
        require(((var_j + 0x60) > 0xffffffffffffffff) | ((var_j + 0x60) < var_j));
        uint256 var_j = var_j + 0x60;
        require(!(block.chainid == 0x01) & (address(this) == 0xc79df9d5b229fef82d07bc06ff2a514f194ee022));
        require(0 | (0x41 == 0));
        require(0 > 0x01);
        require(0x01 | (0x41 == 0x41));
        require(0 > 0x41);
        require(0x41 > (arg2), CustomError_8baa579f());
        require(0x41 > 0xffffffffffffffff, CustomError_8baa579f());
        require(((var_j + 0x80) > 0xffffffffffffffff) | ((var_j + 0x80) < var_j), CustomError_8baa579f());
        var_j = var_j + 0x80;
        var_m = msg.data[36:101];
        require(0x40 == var_j.length, CustomError_8baa579f());
        var_j = var_j;
        require(ret0.length, CustomError_8baa579f());
        var_b = 0x03;
        var_a = address(var_b.length);
        var_a = address(arg1);
        require(!(bytes1(storage_map_a[var_a]) < 0x02), "Already voted");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(!bytes1(storage_map_a[var_a])), "Already voted");
        require(0x41 == var_j.length, CustomError_8baa579f());
        require(0 | (0x41 == 0));
        require(0 > 0x01);
        require(0x01 | (0x41 == 0x41));
        require(0 > 0x41);
        require(0x41 > (arg2), CustomError_8baa579f());
        require(0x41 > 0xffffffffffffffff, CustomError_8baa579f());
        require(((var_j + 0x80) > 0xffffffffffffffff) | ((var_j + 0x80) < var_j), CustomError_8baa579f());
        var_j = var_j + 0x80;
        var_m = msg.data[36:101];
        require(0x40 == var_j.length, CustomError_8baa579f());
        var_j = var_j;
        require(ret0.length, CustomError_8baa579f());
        require(0x41 == var_j.length, CustomError_8baa579f());
        var_a = address(arg1);
        require(!(address(storage_map_a[var_a] >> 0x60)), "Kernel not enabled");
        var_a = address(storage_map_a[var_a] >> 0x60);
        var_a = address(arg1);
        require(!(bytes1(storage_map_a[var_a]) < 0x02), "Kernel not enabled");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(0x01 == (bytes1(storage_map_a[var_a])), "Kernel not enabled");
        var_a = address(arg1);
        require(0 > (0 + (uint24(storage_map_a[var_a]))), "Kernel not enabled");
        var_a = address(arg1);
        require(!(bytes1(storage_map_a[var_a]) < 0x04), "Kernel not enabled");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(0x02 - (bytes1(storage_map_a[var_a])), "Kernel not enabled");
        require(0, "Kernel not enabled");
        require(!(0 < (uint24(storage_map_a[var_a] >> 0x18))), "Kernel not enabled");
    }
    
    /// @custom:selector    0xd60b347f
    /// @custom:signature   isInitialized(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isInitialized(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return !(!uint24(storage_map_a[var_a]));
    }
    
    /// @custom:selector    0x666d05f4
    /// @custom:signature   voteStatus(bytes32 arg0, address arg1, address arg2) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function voteStatus(bytes32 arg0, address arg1, address arg2) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg1 - (address(arg1)));
        require(arg2 - (address(arg2)));
        var_a = address(arg1);
        var_a = address(arg2);
        require(!(bytes1(storage_map_a[var_a])) < 0x02);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        return bytes1(storage_map_a[var_a]);
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   eip712Domain() public view returns (uint256)
    function eip712Domain() public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        if (((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a)) {
            uint256 var_a = var_a + 0x40;
            if (((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a)) {
                var_a = var_a + 0x40;
                if (0 < var_t) {
                    return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, (uint248(0x1f + var_a.length) + (var_a + 0xe0) + 0x20) - var_a, block.chainid, address(this), 0, (uint248(0x1f + var_a.length) + (uint248(0x1f + var_a.length) + (var_a + 0xe0) + 0x20) + 0x20) - var_a, var_a.length, var_a.length, var_t);
                }
            }
        }
    }
    
    /// @custom:selector    0x88a01994
    /// @custom:signature   getApproval(address arg0, bytes32 arg1) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function getApproval(address arg0, bytes32 arg1) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        require(!address(storage_map_a[var_a] >> 0x60));
        var_a = address(storage_map_a[var_a] >> 0x60);
        var_a = address(arg0);
        require(!(bytes1(storage_map_a[var_a])) < 0x02);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(0x01 == (bytes1(storage_map_a[var_a])));
        var_a = address(arg0);
        require(0 > (0 + (uint24(storage_map_a[var_a]))));
        var_a = address(arg0);
        require(!(bytes1(storage_map_a[var_a])) < 0x04);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(0x02 - (bytes1(storage_map_a[var_a])));
        return abi.encodePacked(0, 0);
        return abi.encodePacked(0, (!0 < (uint24(storage_map_a[var_a] >> 0x18))));
    }
}