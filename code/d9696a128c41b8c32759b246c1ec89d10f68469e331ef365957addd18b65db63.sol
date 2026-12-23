// heimdall 0.9.2 (decompile), runtime code of 0x9904d7d486468035dcd65872b326545f172b3512, read at block 26,660,000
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
    uint256 public constant fee = 8388608;
    uint256 public constant tickSpacing = 60;
    uint256 public constant hook = 65167492776215681283080700047905384759936942208;
    uint256 public constant universalRouter = 586097839618561743659421846908136714365535234223;
    uint256 public constant EIP712_DOMAIN_TYPEHASH = 63076024560530113402979550242307453568063438748328787417531900361828837441551;
    uint256 public constant fopwCDKKK = 35049903059603303994466956990051004575881823622078467348168123696722538950774;
    uint256 public constant poolManager = 22154441650658625721468672576359056;
    uint256 public constant initialSupply = 1000000000000000000000000000;
    uint256 public constant LAUNCH_PERMIT_TYPEHASH = 12108664791880039768448340322116910661467207489327815207176573775416926824919;
    
    mapping(bytes32 => bytes32) storage_map_b;
    address public operatorSigner;
    
    
    /// @custom:selector    0x64eaf2a7
    /// @custom:signature   Unresolved_64eaf2a7(address arg0, uint256 arg1, uint256 arg2) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_64eaf2a7(address arg0, uint256 arg1, uint256 arg2) public pure {
        require(arg0 == (address(arg0)));
        require(!arg1 > 0xffffffffffffffff);
        require(!(arg1) > 0xffffffffffffffff);
        require(!arg2 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x91dd7346
    /// @custom:signature   Unresolved_91dd7346(uint256 arg0, address arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_91dd7346(uint256 arg0, address arg1) public view {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(0x04444c5dc75cb358380d2e3de08a90 == msg.sender);
        require(!(((0x04 + arg0) + 0x20) + (arg0) - ((0x04 + arg0) + 0x20)) < 0xc0);
        require(!(((0x04 + arg0) + 0x20) + (arg0) - ((0x04 + arg0) + 0x20)) < 0xa0);
        require(!((var_a + 0xa0) < var_a) | ((var_a + 0xa0) > 0xffffffffffffffff));
        require((arg0 + 0x20) == (address(arg0 + 0x20)));
    }
    
    /// @custom:selector    0xcf4cf46d
    /// @custom:signature   Unresolved_cf4cf46d(uint256 arg0, uint256 arg1) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_cf4cf46d(uint256 arg0, uint256 arg1) public pure {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!arg1 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x6717e41c
    /// @custom:signature   usedNonces(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function usedNonces(uint256 arg0) public view returns (bool) {
        uint256 var_b = arg0;
        return !(!bytes1(storage_map_b[var_b]));
    }
}