// heimdall 0.9.2 (decompile), runtime code of 0x49f434d5cecbeebbc5d58e411204a023bcc2a199, read at block 26,680,000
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
    uint256 public constant REQUIRED_HASH = 97707377599771853938706802583856028768059814078567479887140623337886351516613;
    uint256 public constant EIP191_PREFIX = 10647269351596488676498463356227184414979509699365582829139905024246967328371;
    
    mapping(bytes32 => bytes32) storage_map_d;
    address public owner;
    address public treasury;
    mapping(bytes32 => bytes32) storage_map_b;
    mapping(bytes32 => bytes32) storage_map_e;
    
    
    /// @custom:selector    0x8e1e761c
    /// @custom:signature   Unresolved_8e1e761c(address arg0, uint256 arg1, uint256 arg2, bool arg3, uint256 arg4, uint256 arg5) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_8e1e761c(address arg0, uint256 arg1, uint256 arg2, bool arg3, uint256 arg4, uint256 arg5) public {
        require(arg0 == (address(arg0)));
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        require(arg3 == (bytes1(arg3)));
        require(msg.sender == (address(owner)), "not owner");
        require(!(block.timestamp > arg2), "signature already used");
        uint256 var_i = 0x55 + (0x20 + var_i);
        var_j = keccak256(var_k);
        var_l = 0x03;
        require(!(bytes1(storage_map_b[var_j])), "signature already used");
        var_j = var_j;
        var_i = (0x60 + var_i) + 0x20;
        require(var_l);
        require(address(var_y), "signer mismatch");
        require(address(var_y) == (address(arg0)), "signer mismatch");
        var_j = keccak256(var_k);
        storage_map_b[var_j] = 0x01 | (uint248(storage_map_b[var_j]));
        require(!0 < (arg1));
        require(0 < (arg1));
        require(!(((0 + ((0x04 + arg1) + 0x20)) + 0x20) - (0 + ((0x04 + arg1) + 0x20))) < 0x20);
        require((0 + (arg1 + 0x20)) == (address(0 + (arg1 + 0x20))));
        uint256 var_j = address(0 + (arg1 + 0x20));
        require(bytes1(storage_map_b[var_j]));
        uint256 var_ag = address(arg0);
        (bool success, bytes memory ret0) = address(0 + (arg1 + 0x20)).Unresolved_70a08231(var_ag); // staticcall
        var_i = var_i + (uint248(ret0.length + 0x1f));
        require(!((var_i + ret0.length) - var_i) < 0x20);
        require(0 - var_i.length);
        require(!0x3c > (block.timestamp + 0x3c));
        uint256 var_aj = address(arg0);
        require(address(0 + (arg1 + 0x20)).code.length);
        (bool success, bytes memory ret0) = address(0 + (arg1 + 0x20)).Unresolved_d505accf(var_aj); // call
        var_aj = address(arg0);
        (bool success, bytes memory ret0) = address(0 + (arg1 + 0x20)).Unresolved_23b872dd(var_aj); // call
        var_i = var_i + (uint248(ret0.length + 0x1f));
        if (!((var_i + ret0.length) - var_i) < 0x20) {
            require(!((var_i + ret0.length) - var_i) < 0x20);
            require(var_i.length == var_i.length);
        }
        var_aj = address(arg0);
        (bool success, bytes memory ret0) = address(0 + (arg1 + 0x20)).Unresolved_23b872dd(var_aj); // call
        var_i = var_i + (uint248(ret0.length + 0x1f));
        if (!((var_i + ret0.length) - var_i) < 0x20) {
            require(!((var_i + ret0.length) - var_i) < 0x20);
            require(var_i.length == var_i.length);
        }
        require(0 > 0, "nothing drained");
    }
    
    /// @custom:selector    0x76ce28f1
    /// @custom:signature   Unresolved_76ce28f1(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_76ce28f1(address arg0, uint256 arg1) public {
        require(arg0 == (address(arg0)));
        require(arg1 == arg1);
        require(msg.sender == (address(owner)), "not owner");
        address var_e = address(arg0);
        storage_map_d[var_e] = arg1 | (uint248(storage_map_d[var_e]));
    }
    
    /// @custom:selector    0xaef18bf7
    /// @custom:signature   usedHashes(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function usedHashes(bytes32 arg0) public view returns (bool) {
        uint256 var_b = arg0;
        return !(!bytes1(storage_map_e[var_b]));
    }
    
    /// @custom:selector    0x1aafb720
    /// @custom:signature   Unresolved_1aafb720(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_1aafb720(address arg0, uint256 arg1) public {
        require(arg0 == (address(arg0)));
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        require(msg.sender == (address(owner)), "not owner");
        require(!0 < (arg1));
        require(0 < (arg1));
        require(!(((0 + ((0x04 + arg1) + 0x20)) + 0x20) - (0 + ((0x04 + arg1) + 0x20))) < 0x20);
        require((0 + (arg1 + 0x20)) == (address(0 + (arg1 + 0x20))));
        uint256 var_e = address(0 + (arg1 + 0x20));
        require(bytes1(storage_map_d[var_e]));
        address var_b = address(arg0);
        (bool success, bytes memory ret0) = address(0 + (arg1 + 0x20)).Unresolved_70a08231(var_b); // staticcall
        uint256 var_g = var_g + (uint248(ret0.length + 0x1f));
        require(!((var_g + ret0.length) - var_g) < 0x20);
        require(0 - var_g.length);
        address var_c = address(arg0);
        (bool success, bytes memory ret0) = address(0 + (arg1 + 0x20)).Unresolved_23b872dd(var_c); // call
        var_g = var_g + (uint248(ret0.length + 0x1f));
        if (!((var_g + ret0.length) - var_g) < 0x20) {
            require(!((var_g + ret0.length) - var_g) < 0x20);
            require(var_g.length == var_g.length);
        }
    }
    
    /// @custom:selector    0xdaf9c210
    /// @custom:signature   whitelistedTokens(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function whitelistedTokens(address arg0) public view returns (bool) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        return !(!bytes1(storage_map_e[var_b]));
    }
    
    /// @custom:selector    0x069c9fae
    /// @custom:signature   recoverTokens(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function recoverTokens(address arg0, uint256 arg1) public {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(owner)), "not owner");
        address var_b = address(owner);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(var_b); // call
        uint256 var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!((var_e + ret0.length) - var_e) < 0x20);
        require(var_e.length == var_e.length);
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   transferOwnership(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function transferOwnership(address arg0) public {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(owner)), "not owner");
        require(address(arg0), "zero address");
        owner = (address(arg0)) | (uint96(owner));
    }
    
    /// @custom:selector    0x7f51bb1f
    /// @custom:signature   updateTreasury(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function updateTreasury(address arg0) public {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(owner)), "not owner");
        require(address(arg0), "zero address");
        treasury = (address(arg0)) | (uint96(treasury));
    }
    
    /// @custom:selector    0x04104abd
    /// @custom:signature   Unresolved_04104abd(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_04104abd(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
}