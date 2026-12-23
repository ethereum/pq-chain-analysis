// heimdall 0.9.2 (decompile), runtime code of 0x16b628a4308c4932758bdba1f949b3d7960fa4a8, read at block 26,660,000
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
    uint256 public constant USDC = 917551056842671309452305380979543736893630245704;
    uint256 public constant RECEIVER = 340529310911388012047588099492402246323098748944;
    uint256 public constant RELAYER = 1040693881621394598152362624493894772972541698740;
    
    mapping(bytes32 => bytes32) storage_map_b;
    mapping(bytes32 => bytes32) storage_map_a;
    
    error Nothing();
    
    /// @custom:selector    0xf698da25
    /// @custom:signature   domainSeparator() public view returns (uint256)
    function domainSeparator() public view returns (uint256) {
        return keccak256(var_i);
    }
    
    /// @custom:selector    0x7ecebe00
    /// @custom:signature   nonces(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function nonces(address arg0) public view returns (uint256) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        return storage_map_a[var_b];
    }
    
    /// @custom:selector    0xfcee4d58
    /// @custom:signature   Unresolved_fcee4d58(address arg0, uint256 arg1, uint256 arg2, bool arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_fcee4d58(address arg0, uint256 arg1, uint256 arg2, bool arg3, uint256 arg4, uint256 arg5) public payable {
        require(arg0 == (address(arg0)));
        require(arg3 == (bytes1(arg3)));
        require(0xb64a53def402e93b7faa484f0a65d0a40a8be2b4 == msg.sender, CustomError_4bd574ec());
        require(!(block.timestamp > arg2), CustomError_4bd574ec());
        address var_a = address(arg0);
        uint256 var_b = 0;
        require(arg1 == storage_map_b[var_a], CustomError_4bd574ec());
        uint256 var_i = 0xc0 + var_i;
        uint256 var_l = arg1;
        var_i = 0xa0 + var_i;
        require(var_b);
        require(!(address(var_z)), CustomError_5cd5d233());
        require(!(!(address(var_z)) == (address(arg0))), CustomError_5cd5d233());
        require(!0x01 > (arg1 + 0x01));
        var_a = address(arg0);
        storage_map_b[var_a] = var_l + 0x01;
        address var_ab = address(arg0);
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).balanceOf(var_ab); // staticcall
        var_i = var_i + (uint248(ret0.length + 0x1f));
        require(!((var_i + ret0.length) - var_i) < 0x20);
        address var_ac = address(arg0);
        address var_ad = address(this);
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).allowance(var_ac, var_ad); // staticcall
        var_i = var_i + (uint248(ret0.length + 0x1f));
        require(!(((var_i + ret0.length) - var_i) < 0x20), CustomError_f9820cc1());
        require(!(var_i.length < var_i.length), CustomError_f9820cc1());
        require(0 - var_i.length, CustomError_f9820cc1());
        var_ad = address(arg0);
        (bool success, bytes memory ret0) = address(0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).gasprice_bit_ether(var_ad); // call
        var_i = var_i + (uint248(ret0.length + 0x1f));
        require(!(((var_i + ret0.length) - var_i) < 0x20), "transferFrom");
        require(var_i.length == var_i.length, "transferFrom");
        require(var_i.length, "transferFrom");
        require(!(!address(var_z)), CustomError_5cd5d233());
    }
}