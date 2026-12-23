// heimdall 0.9.2 (decompile), runtime code of 0xb63a227ba7d1cb9df9d68b4e217da3b4bd0a0b9a, read at block 26,660,000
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
    uint256 public constant m1Token = 917551056842671309452305380979543736893630245704;
    uint256 public constant usdtToken = 1248875146012964071876423320777688075155124985543;
    uint256 public constant trustedSigner = 356064786483942178371182947831307903606513012187;
    uint256 public constant uniswapRouter = 697323163401596485410334513241460920685086001293;
    
    mapping(bytes32 => bytes32) storage_map_a;
    
    
    /// @custom:selector    0xfc19bcf9
    /// @custom:signature   Unresolved_fc19bcf9(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_fc19bcf9(address arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure {
        require(arg0 == (address(arg0)));
        require(!arg2 > 0xffffffffffffffff);
        require(!(arg2) > 0xffffffffffffffff);
        require(!arg3 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x0a340be4
    /// @custom:signature   Unresolved_0a340be4(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_0a340be4(uint256 arg0) public view returns (bool) {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!((var_c + (uint248(0x3f + (arg0 + 0x1f)))) < var_c) | ((var_c + (uint248(0x3f + (arg0 + 0x1f)))) > 0xffffffffffffffff));
        var_e = msg.data[36:36];
        return !(!bytes1(storage_map_a[var_e]));
    }
}