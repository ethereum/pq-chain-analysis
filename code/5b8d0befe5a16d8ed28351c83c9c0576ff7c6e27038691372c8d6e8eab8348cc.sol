// heimdall 0.9.2 (decompile), runtime code of 0xf000a3b10e1920adc6e7d829828e3357fc5128a9, read at block 26,700,000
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
    bytes public constant identify = 0xBytes([83, 116, 97, 114, 107, 87, 97, 114, 101, 95, 67, 111, 109, 109, 105, 116, 116, 101, 101, 95, 50, 48, 49, 57, 95, 49]);
    
    mapping(bytes32 => bytes32) storage_map_a;
    mapping(bytes32 => bytes32) storage_map_d;
    bool public hasRegisteredFact;
    mapping(bytes32 => bytes32) storage_map_b;
    uint256 public signaturesRequired;
    
    
    /// @custom:selector    0x6a938567
    /// @custom:signature   isValid(bytes32 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function isValid(bytes32 arg0) public view returns (bool) {
        uint256 var_a = arg0;
        return !(!bytes1(storage_map_a[var_a]));
    }
    
    /// @custom:selector    0xa230c524
    /// @custom:signature   isMember(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isMember(address arg0) public view returns (bool) {
        address var_b = address(arg0);
        return !(!bytes1(storage_map_b[var_b]));
    }
    
    /// @custom:selector    0x504f7f6f
    /// @custom:signature   Unresolved_504f7f6f(uint256 arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_504f7f6f(uint256 arg0, uint256 arg1, uint256 arg2) public payable {
        require(!arg1 > 0x0100000000);
        require(!(arg1 < (0x41 * signaturesRequired)), "INVALID_AVAILABILITY_PROOF_LENGTH");
        require(!0 < signaturesRequired);
        require(0x40 < (arg1));
        var_c = 0x20 + var_c;
        require(var_p);
        address var_q = address(var_r);
        require(bytes1(storage_map_d[var_q]), "NON_SORTED_SIGNATURES");
        require(address(var_r) > 0, "NON_SORTED_SIGNATURES");
        var_q = arg0;
        storage_map_d[var_q] = 0x01 | (uint248(storage_map_d[var_q]));
        require(bytes1(hasRegisteredFact));
        hasRegisteredFact = 0x01 | (uint248(hasRegisteredFact));
    }
}